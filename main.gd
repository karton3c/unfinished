extends Node2D
# Level building, camera, enemies and gates.

const Player := preload("res://player.gd")
static var scene := 1    # kept when the game reloads
const HUB := 0
static var to_table := false   # key 4: start next to the spiders
var Level = load("res://hub.gd" if scene == HUB else "res://scene_0%d.gd" % scene)
const INK := Color(0.1, 0.1, 0.12)
const RED := Color(0.85, 0.25, 0.3)
const LOOK_AHEAD := 80.0
const LOOK_SPEED := 1.2
const FOLLOW_SPEED := 6.0
const BLOT_SPEED := 70.0
const HUNT_SPEED := 130.0
const SPIT_EVERY := 1.6
const SPIT_SPEED := 260.0
const CHASE_SPEED := 90.0

var player: CharacterBody2D
var camera := Camera2D.new()
var label := Label.new()
var title := Label.new()
var blots: Array = []
var shots: Array = []
var gates: Array = []     # gate bodies, null once opened
var look := 0.0
var shake := 0.0
var portal_open := false
var portal_grow := 0.0   # 0..1, the door drawing itself
var doors: Array = []   # paint door bodies, null once blown up

func _ready() -> void:
	for r in Level.PLATFORMS:
		add_block(r).add_to_group("ground")
	for g in Level.GATES:
		gates.append(add_block(g.rect))
	for d in Level.PAINT_DOORS:
		doors.append(add_block(d))
	player = Player.new()
	player.spawn = Level.START
	if to_table:
		to_table = false
		player.spawn = Vector2(-150, 1060)
	player.position = player.spawn
	add_child(player)
	player.cut.connect(on_cut)
	player.died.connect(reset_blots)
	player.has_burst = scene > 1 or scene == HUB
	player.burst.connect(on_burst)
	reset_blots()
	if Level.get_script_constant_map().has("SPIDERS"):
		var stealth = load("res://stealth.gd").new()
		add_child(stealth)
		stealth.setup(Level, player)
		player.cut.connect(stealth.cut)

	camera.position = player.position
	camera.limit_left = int(Level.get_script_constant_map().get("MIN_X", 0.0))
	camera.limit_right = int(Level.END_X)
	player.kill_y = Level.get_script_constant_map().get("KILL_Y", 900.0)
	camera.limit_bottom = int(player.kill_y - 100)
	add_child(camera)
	camera.make_current()

	var hud := CanvasLayer.new()
	add_child(hud)
	for l in [label, title]:
		l.add_theme_color_override("font_color", INK)
		hud.add_child(l)
	label.position = Vector2(20, 16)
	label.text = "A/D - move   Space - jump   K - keyframe   R - restart"
	title.text = Level.TITLE
	title.add_theme_font_size_override("font_size", 56)
	title.position = Vector2(380, 160)
	title.create_tween().tween_property(title, "modulate:a", 0.0, 1.5).set_delay(2.0)

func add_block(r: Rect2) -> StaticBody2D:
	var body := StaticBody2D.new()
	body.position = r.get_center()
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = r.size
	col.shape = shape
	body.add_child(col)
	add_child(body)
	return body

func reset_blots() -> void:
	blots.clear()
	shots.clear()
	for s in Level.WALKERS:
		blots.append({"pos": Vector2(s[0], s[1]), "min": s[2], "max": s[3], "dir": 1.0, "alive": true})
	for c in Level.CHASERS:
		blots.append({"pos": Vector2(c[0], c[1]), "home": Vector2(c[0], c[1]), "from": c[2], "to": c[3], "dir": -1.0, "alive": true, "spit": SPIT_EVERY})

# Enter: next scene after the end.
# Keys 1 / 2 / 3 (hub) jump between levels, in development builds only
func _unhandled_key_input(event: InputEvent) -> void:
	if not event.pressed or event.echo:
		return
	var next := -1
	if event.physical_keycode == KEY_ENTER and scene == 1 and player.position.x > Level.END_AT:
		next = 2
	elif OS.is_debug_build():
		match event.physical_keycode:
			KEY_1: next = 1
			KEY_2: next = 2
			KEY_3: next = HUB
			KEY_4:
				next = HUB
				to_table = true
	if next >= 0:
		scene = next
		Engine.time_scale = 1.0
		get_tree().reload_current_scene.call_deferred()

func body_position() -> Vector2:
	return player.position if player.marker == null else player.marker

func _physics_process(delta: float) -> void:
	update_blots(delta)
	update_shots(delta)
	look = lerpf(look, signf(player.velocity.x) * LOOK_AHEAD, 1.0 - exp(-LOOK_SPEED * delta))
	camera.position = camera.position.lerp(player.position + Vector2(look, -60), 1.0 - exp(-FOLLOW_SPEED * delta))
	shake = move_toward(shake, 0.0, 30.0 * delta)
	camera.offset = Vector2(randf_range(-shake, shake), randf_range(-shake, shake))
	for c in Level.CHECKPOINTS:
		if player.is_on_floor() and player.position.distance_to(c) < 120:
			player.spawn = c
	if not player.has_burst and player.position.x > Level.BURST_PICKUP.x - 20:
		player.has_burst = true
		label.text = "New: hold L to burst with paint"
	if player.position.x > Level.END_AT:
		title.text = "END OF SCENE 0%d\n%s" % [scene, "Press Enter to continue" if scene == 1 else "To be drawn..."]
		title.modulate.a = 1.0
	update_portal()
	queue_redraw()

# Walk into the finished door (in your body, not as a spirit)
func update_portal() -> void:
	if portal_grow < 1.0 or player.marker != null:
		return
	var door: Vector2 = Level.get_script_constant_map()["PORTAL"]["door"]
	if absf(player.position.x - door.x) < 20 and absf(player.position.y - (door.y - 24)) < 30:
		portal_grow = 0.0
		scene = HUB
		Engine.time_scale = 1.0
		get_tree().reload_current_scene.call_deferred()

func update_blots(delta: float) -> void:
	for b in blots:
		if not b.alive:
			continue
		if b.has("spit"):
			var target := body_position()
			var awake: bool = target.x > b.from and target.x < b.to
			b.pos = b.pos.move_toward(target if awake else b.home, CHASE_SPEED * delta)
			b.dir = signf(target.x - b.pos.x)
			b.spit = b.spit - delta if awake else SPIT_EVERY
			if b.spit <= 0:
				b.spit = SPIT_EVERY
				shots.append({"pos": b.pos, "vel": (target - b.pos).normalized() * SPIT_SPEED, "life": 3.0})
		else:
			var body = player.marker
			var speed := BLOT_SPEED
			if body != null and absf(body.y - b.pos.y) < 90 and absf(body.x - b.pos.x) < 450:
				b.dir = signf(body.x - b.pos.x)
				speed = HUNT_SPEED
			var old_x: float = b.pos.x
			b.pos.x = clampf(b.pos.x + b.dir * speed * delta, b.min, b.max)
			if line_blocks(b.pos, old_x, b.dir):
				b.pos.x = old_x
				b.dir = -b.dir
			if speed == BLOT_SPEED and (b.pos.x <= b.min or b.pos.x >= b.max):
				b.dir = 1.0 if b.pos.x <= b.min else -1.0
		var hurt := body_position()
		if not player.returning and absf(hurt.x - b.pos.x) < 28 and absf(hurt.y - b.pos.y) < 34:
			player.die()
			return

# The ink line stops walking blots (a line lying on the floor does not)
func line_blocks(pos: Vector2, old_x: float, dir: float) -> bool:
	if not is_instance_valid(player.line):
		return false
	for h in [6.0, -14.0]:
		var from := Vector2(old_x, pos.y + h)
		var to := Vector2(pos.x + dir * 16.0, pos.y + h)
		if Geometry2D.segment_intersects_segment(from, to, player.line_a, player.line_b) != null:
			return true
	return false

func update_shots(delta: float) -> void:
	for s in shots.duplicate():
		var old: Vector2 = s.pos
		s.pos += s.vel * delta
		s.life -= delta
		var blocked: bool = s.life <= 0
		for r in Level.PLATFORMS:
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
		if b.alive and not b.has("spit") and Geometry2D.get_closest_point_to_segment(b.pos, from, to).distance_to(b.pos) < 34:
			b.alive = false
			hit = true
	for i in gates.size():
		var g = Level.GATES[i]
		if gates[i] != null and Geometry2D.segment_intersects_segment(from, to, g.top, g.bottom) != null:
			gates[i].queue_free()
			gates[i] = null
			hit = true
	if hit:
		shake = 5.0
		Engine.time_scale = 0.05
		await get_tree().create_timer(0.07, true, false, true).timeout
		Engine.time_scale = 1.0

func on_burst(at: Vector2) -> void:
	var portal = Level.get_script_constant_map().get("PORTAL")
	if portal != null and not portal_open and at.distance_to(portal["paint"]) < 190:
		portal_open = true
		create_tween().tween_property(self, "portal_grow", 1.0, 1.0)
	for b in blots:
		if b.pos.distance_to(at) < 190:
			if b.has("spit"):   # chasers only get pushed away
				b.pos += (b.pos - at).normalized() * 300.0
			else:
				b.alive = false
	shots.clear()
	for i in doors.size():
		if doors[i] != null and Level.PAINT_DOORS[i].get_center().distance_to(at) < 230:
			doors[i].queue_free()
			doors[i] = null
	shake = 9.0

func _draw() -> void:
	for n in doors.size():
		var door: Rect2 = Level.PAINT_DOORS[n]
		if doors[n] != null:
			draw_rect(door, RED)
		else:
			for i in 14:
				draw_circle(door.get_center() + Vector2.from_angle(i * 2.4) * (20 + i * 9), 18 - i, Color(RED, 0.6))
	if not player.has_burst:
		draw_circle(Level.BURST_PICKUP, 16, RED)
	if scene == 1:
		# her bedroom in color: wall, window, bed, desk
		draw_rect(Rect2(0, 200, 800, 400), Color(0.72, 0.66, 0.85, 0.5))
		draw_rect(Rect2(260, 260, 180, 140), Color(0.6, 0.8, 0.95))
		draw_rect(Rect2(260, 260, 180, 140), INK, false, 4.0)
		draw_line(Vector2(350, 260), Vector2(350, 400), INK, 3.0)
		draw_rect(Rect2(20, 550, 190, 50), Color(0.55, 0.45, 0.7))
		draw_rect(Rect2(30, 530, 60, 20), Color.WHITE)
		draw_rect(Rect2(600, 520, 150, 12), Color(0.6, 0.4, 0.25))
		draw_line(Vector2(610, 530), Vector2(610, 600), INK, 4.0)
		draw_line(Vector2(740, 530), Vector2(740, 600), INK, 4.0)
	# sketched furniture: picture frames, lamps and shelves
	for i in int(Level.END_X / 800):
		var x := 1100.0 + i * 800.0
		draw_rect(Rect2(x, 300, 80, 100), Color(INK, 0.2), false, 2.0)
		draw_line(Vector2(x + 250, 150), Vector2(x + 250, 250), Color(INK, 0.2), 2.0)
		draw_circle(Vector2(x + 250, 265), 18, Color(INK, 0.12))
		draw_rect(Rect2(x + 420, 440, 130, 10), Color(INK, 0.2))
	for r in Level.get_script_constant_map().get("SKETCHES", []):
		draw_rect(r, Color(INK, 0.3), false, 2.0)
	for r in Level.PLATFORMS:
		draw_rect(r, Color(INK, 0.08))
		draw_rect(r, INK, false, 3.0)
	for c in Level.CHECKPOINTS:
		draw_line(c + Vector2(0, 40), c + Vector2(0, -10), INK, 2.0)
		draw_circle(c + Vector2(0, -14), 6, INK)
	for i in gates.size():
		var g = Level.GATES[i]
		if gates[i] == null:   # color comes back
			draw_circle(g.rect.get_center(), 170, Color(1.0, 0.75, 0.3, 0.25))
		else:
			draw_line(g.top, g.bottom, RED, 5.0)
			draw_line(g.top, g.rect.position + Vector2(15, 0), RED, 3.0)
			draw_rect(g.rect, Color(INK, 0.25))
			draw_rect(g.rect, INK, false, 4.0)
	for n in Level.NOTES:
		draw_string(ThemeDB.fallback_font, n[0], n[1], HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color(INK, 0.7))
	var portal = Level.get_script_constant_map().get("PORTAL")
	if portal != null:
		if not portal_open:   # paint collecting on the floor
			for i in 9:
				draw_circle(portal["paint"] + Vector2((i - 4) * 14, -2), 10 - absi(i - 4), RED)
		else:
			var h := 90.0 * portal_grow
			var r := Rect2(portal["door"] + Vector2(-28, -h), Vector2(56, h))
			draw_rect(r, Color(RED, 0.5))
			draw_rect(r, INK, false, 4.0)
			if portal_grow >= 1.0:
				draw_circle(portal["door"] + Vector2(16, -44), 4, INK)
	for s in shots:
		draw_circle(s.pos, 7, INK)
	for b in blots:
		if not b.alive:
			draw_circle(b.pos, 24, Color(INK, 0.3))
			continue
		draw_circle(b.pos, 16, INK)
		if b.has("spit"):
			for i in 6:
				draw_line(b.pos, b.pos + Vector2.from_angle(i * TAU / 6) * 25, INK, 3.0)
		draw_circle(b.pos + Vector2(b.dir * 6, -4), 3, RED if b.has("spit") else Color.WHITE)
