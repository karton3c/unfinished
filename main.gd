extends Node2D
# Level, camera, enemies and the rope gate.

const Player := preload("res://player.gd")
const INK := Color(0.1, 0.1, 0.12)
const END_X := 6400.0
const LOOK_AHEAD := 80.0     # how far the camera looks ahead
const LOOK_SPEED := 1.2      # how fast it switches sides when turning
const FOLLOW_SPEED := 6.0    # how fast it catches up

# Rect2(x, y, width, height)
var platforms: Array[Rect2] = [
	Rect2(-20, -900, 20, 1800),      # left wall
	Rect2(0, 600, 700, 300),         # start
	Rect2(850, 520, 250, 30),        # small jumps
	Rect2(1220, 440, 250, 30),
	Rect2(1600, 520, 600, 380),
	Rect2(2500, 520, 500, 380),      # gap: needs a keyframe (K)
	Rect2(2850, 340, 450, 30),       # high ledge: keyframe
	Rect2(3450, 340, 200, 30),
	Rect2(3950, 340, 200, 30),       # gap in the air
	Rect2(4300, 450, 200, 30),
	Rect2(4650, 600, 700, 300),      # rest area
	Rect2(5200, 420, 250, 30),       # climb
	Rect2(4880, 240, 220, 30),
	Rect2(5250, 60, 500, 30),
	Rect2(6050, 60, 350, 30),        # finish
	Rect2(END_X, -900, 20, 1800),    # right wall
]
var checkpoints: Array[Vector2] = [Vector2(1650, 480), Vector2(2900, 300), Vector2(4700, 560), Vector2(5300, 20)]
var goal := Rect2(6300, 0, 40, 60)
var player: CharacterBody2D
var camera := Camera2D.new()
var label := Label.new()
var look := 0.0
var shake := 0.0
# Ink blots: [start x, y, left limit, right limit]
var spawns := [[1950.0, 504.0, 1800.0, 2170.0], [4900.0, 584.0, 4780.0, 5040.0], [5600.0, 44.0, 5450.0, 5720.0]]
var blots: Array = []
# Spitters stand still and shoot ink at your body; your line blocks the shots
var spitters := [Vector2(2750, 504), Vector2(6200, 44)]
var shots: Array = []
const SPIT_EVERY := 1.6
const SPIT_SPEED := 260.0
const SPIT_RANGE := 500.0
# Cut the rope with your return path to open the gate
const GATE := Rect2(5070, 270, 30, 330)
const ROPE_TOP := Vector2(4950, 270)
const ROPE_BOTTOM := Vector2(4950, 490)
var gate_body: StaticBody2D
var rope_cut := false
const BLOT_SPEED := 70.0
const HUNT_SPEED := 130.0   # when it sees the abandoned body

func _ready() -> void:
	for r in platforms:
		var body := StaticBody2D.new()
		body.position = r.get_center()
		body.add_to_group("ground")
		var col := CollisionShape2D.new()
		var shape := RectangleShape2D.new()
		shape.size = r.size
		col.shape = shape
		body.add_child(col)
		add_child(body)
	gate_body = StaticBody2D.new()
	gate_body.position = GATE.get_center()
	var gate_col := CollisionShape2D.new()
	var gate_shape := RectangleShape2D.new()
	gate_shape.size = GATE.size
	gate_col.shape = gate_shape
	gate_body.add_child(gate_col)
	add_child(gate_body)
	player = Player.new()
	player.spawn = Vector2(100, 560)
	player.position = player.spawn
	add_child(player)

	player.cut.connect(on_cut)
	player.died.connect(reset_blots)
	reset_blots()

	camera.position = player.position
	camera.limit_left = 0
	camera.limit_right = int(END_X)
	camera.limit_bottom = 800
	add_child(camera)
	camera.make_current()

	var hud := CanvasLayer.new()   # HUD stays still while the world scrolls
	add_child(hud)
	label.position = Vector2(20, 16)
	label.add_theme_color_override("font_color", INK)
	label.text = "A/D - move   Space - jump   K - keyframe   R - restart"
	hud.add_child(label)

func _physics_process(delta: float) -> void:
	# Camera
	look = lerpf(look, signf(player.velocity.x) * LOOK_AHEAD, 1.0 - exp(-LOOK_SPEED * delta))
	var target := player.position + Vector2(look, -60)
	camera.position = camera.position.lerp(target, 1.0 - exp(-FOLLOW_SPEED * delta))

	update_blots(delta)
	update_shots(delta)
	shake = move_toward(shake, 0.0, 30.0 * delta)
	camera.offset = Vector2(randf_range(-shake, shake), randf_range(-shake, shake))
	queue_redraw()

	for c in checkpoints:
		if player.is_on_floor() and player.position.distance_to(c) < 120:
			player.spawn = c
	if goal.grow(10).has_point(player.position):
		label.text = "Finished! Press R to play again."

func reset_blots() -> void:
	blots.clear()
	for s in spawns:
		blots.append({"pos": Vector2(s[0], s[1]), "min": s[2], "max": s[3], "dir": 1.0, "alive": true})
	shots.clear()
	for pos in spitters:
		blots.append({"pos": pos, "min": pos.x, "max": pos.x, "dir": -1.0, "alive": true, "spit": SPIT_EVERY})

func update_blots(delta: float) -> void:
	for b in blots:
		if not b.alive:
			continue
		if b.has("spit"):
			update_spitter(b, delta)
			continue
		var body = player.marker   # null when you are not a spirit
		var speed := BLOT_SPEED
		if body != null and absf(body.y - b.pos.y) < 90 and absf(body.x - b.pos.x) < 450:
			b.dir = signf(body.x - b.pos.x)
			speed = HUNT_SPEED
		b.pos.x = clampf(b.pos.x + b.dir * speed * delta, b.min, b.max)
		if speed == BLOT_SPEED and (b.pos.x <= b.min or b.pos.x >= b.max):
			b.dir = 1.0 if b.pos.x <= b.min else -1.0
		# only the body can be hurt, the spirit passes through
		var hurt: Vector2 = player.position if body == null else body
		if not player.returning and absf(hurt.x - b.pos.x) < 28 and absf(hurt.y - b.pos.y) < 34:
			player.die()
			return

func body_position() -> Vector2:
	return player.position if player.marker == null else player.marker

func update_spitter(b: Dictionary, delta: float) -> void:
	var aim := body_position() - (b.pos as Vector2)
	if aim.length() > SPIT_RANGE:
		b.spit = SPIT_EVERY
		return
	b.dir = signf(aim.x)
	b.spit -= delta
	if b.spit <= 0:
		b.spit = SPIT_EVERY
		shots.append({"pos": b.pos, "vel": aim.normalized() * SPIT_SPEED, "life": 3.0})

func update_shots(delta: float) -> void:
	for s in shots.duplicate():
		var old: Vector2 = s.pos
		s.pos += s.vel * delta
		s.life -= delta
		var blocked: bool = s.life <= 0 or (not rope_cut and GATE.has_point(s.pos))
		for r in platforms:
			blocked = blocked or r.has_point(s.pos)
		if is_instance_valid(player.line):
			blocked = blocked or Geometry2D.segment_intersects_segment(old, s.pos, player.line_a, player.line_b) != null
		if blocked:
			shots.erase(s)
		elif not player.returning and body_position().distance_to(s.pos) < 22:
			player.die()
			return

func on_cut(from: Vector2, to: Vector2) -> void:
	var hit := false
	for b in blots:
		if b.alive and Geometry2D.get_closest_point_to_segment(b.pos, from, to).distance_to(b.pos) < 34:
			b.alive = false
			hit = true
	if not rope_cut and Geometry2D.segment_intersects_segment(from, to, ROPE_TOP, ROPE_BOTTOM) != null:
		rope_cut = true
		gate_body.queue_free()
		hit = true
	if hit:
		shake = 5.0
		Engine.time_scale = 0.05
		await get_tree().create_timer(0.07, true, false, true).timeout
		Engine.time_scale = 1.0

func _draw() -> void:
	for i in 60:   # background strokes to show movement
		var p := Vector2(i * 113.0, 80.0 + (i * 197) % 520)
		draw_line(p, p + Vector2(50, -30), Color(INK, 0.12), 2.0)
	for r in platforms:
		draw_rect(r, Color(INK, 0.08))
		draw_rect(r, INK, false, 3.0)
	for c in checkpoints:
		draw_line(c + Vector2(0, 40), c + Vector2(0, -10), INK, 2.0)
		draw_circle(c + Vector2(0, -14), 6, INK)
	for b in blots:
		if b.alive:
			draw_circle(b.pos, 16, INK)
			draw_circle(b.pos + Vector2(b.dir * 6, -4), 3, Color.WHITE)
		else:
			for i in 8:   # splat left after a cut
				draw_circle(b.pos + Vector2.from_angle(i * 0.8) * (14 + i * 3), 6 - i * 0.5, Color(INK, 0.6))
	if rope_cut:
		draw_line(ROPE_TOP, ROPE_TOP + Vector2(8, 60), INK, 3.0)
		draw_rect(Rect2(GATE.position, Vector2(GATE.size.x, 24)), INK, false, 3.0)
	else:
		draw_line(ROPE_TOP, ROPE_BOTTOM, INK, 3.0)
		draw_circle(ROPE_BOTTOM, 6, INK)
		draw_line(ROPE_TOP, GATE.position + Vector2(15, 0), INK, 3.0)
		draw_rect(GATE, Color(INK, 0.25))
		draw_rect(GATE, INK, false, 4.0)
	for s in shots:
		draw_circle(s.pos, 7, INK)
	for b in blots:
		if b.alive and b.has("spit"):   # spikes mark a spitter
			for i in 6:
				draw_line(b.pos, b.pos + Vector2.from_angle(i * TAU / 6) * 25, INK, 3.0)
			draw_circle(b.pos + Vector2(b.dir * 6, -4), 4, Color(0.85, 0.25, 0.3))
	draw_rect(goal, Color(0.85, 0.25, 0.3))
