# Sound, spiders, webs and the throwable button
extends Node2D

const INK := Color(0.1, 0.1, 0.12)
var level
var player: CharacterBody2D
var spiders: Array = []
var rings: Array = []
var web: StaticBody2D
var buttons: Array = []   # loose ones: {pos, vel}
var held := false
var sewn := 0              # buttons already in the door (kept after death)
var door: StaticBody2D
var was_air := false
var step_t := 0.0
const PAPER := Color(0.96, 0.93, 0.84)
const CELLAR := Color(0.36, 0.34, 0.33)
var dark := 0.0   # 0 upstairs, 1 in the cellar
var tangled := 0   # Space presses left

func setup(l, p: CharacterBody2D) -> void:
	level = l
	player = p
	player.died.connect(reset)
	player.burst.connect(on_burst)
	door = StaticBody2D.new()
	door.position = Vector2(level.DOOR_X, level.FLOOR - 275)
	var shape := RectangleShape2D.new()
	shape.size = Vector2(40, 550)
	var col := CollisionShape2D.new()
	col.shape = shape
	door.add_child(col)
	add_child(door)
	reset()

func reset() -> void:
	spiders.clear()
	for s in level.SPIDERS:
		spiders.append({"pos": s, "state": "sleep", "target": s.x, "wait": 0.0, "from": s.x, "hunt": true})
	buttons = [{"pos": level.BUTTON, "vel": Vector2.ZERO}]
	held = false
	free_player()
	if is_instance_valid(web):
		web.queue_free()

func noise(at: Vector2, radius: float, own := true) -> void:
	rings.append({"pos": at, "max": radius, "r": 0.0})
	for s in spiders:
		if s.pos.distance_to(at) < radius and s.wait <= 0.0:
			s.hunt = own
			s.target = clampf(at.x, level.UT_MIN_X + 40.0, level.END_X - 40.0)
			if s.state != "run":
				s.state = "listen"
				s.wait = 0.8

func on_burst(at: Vector2) -> void:
	noise(at, 1200.0)
	if at.distance_to(level.KIT) < 190:
		for i in range(buttons.size(), 3):
			buttons.append({"pos": level.KIT + Vector2(0, -20), "vel": Vector2(-90 + i * 90, -300)})

func free_player() -> void:
	tangled = 0
	player.set_physics_process(true)

func _unhandled_key_input(event: InputEvent) -> void:
	if not event.pressed or event.echo:
		return
	if tangled > 0:
		if event.physical_keycode == KEY_SPACE:
			get_viewport().set_input_as_handled()   # escaping must not also jump
			tangled -= 1
			if tangled == 0:
				free_player()
				for s in spiders:
					s.wait = 1.5
					s.state = "listen"
					s.target = s.pos.x
	elif event.physical_keycode == KEY_E and player.marker == null:
		if held:
			held = false
			if is_instance_valid(door) and absf(player.position.x - level.DOOR_X) < 80:
				sewn += 1
				if sewn >= 3:
					door.queue_free()
			else:
				buttons.append({"pos": player.position, "vel": Vector2(player.facing * 1600.0, -420.0)})
		else:
			for item in buttons:
				if player.position.distance_to(item.pos) < 55:
					buttons.erase(item)
					held = true
					break

# The return path of your ink line tears the web
func cut(from: Vector2, to: Vector2) -> void:
	var a := Vector2(level.GAP[0], (level.FLOOR +4))
	var b := Vector2(level.GAP[1], (level.FLOOR +4))
	for off in [Vector2.ZERO, Vector2(0, 24)]:
		if is_instance_valid(web) and Geometry2D.segment_intersects_segment(from + off, to + off, a, b) != null:
			web.queue_free()

func make_web() -> void:
	if is_instance_valid(web):
		web.queue_free()
	web = StaticBody2D.new()
	web.position = Vector2((level.GAP[0] + level.GAP[1]) / 2, (level.FLOOR +4))
	var shape := RectangleShape2D.new()
	shape.size = Vector2(level.GAP[1] - level.GAP[0] + 20, 8)
	var col := CollisionShape2D.new()
	col.shape = shape
	col.one_way_collision = true
	web.add_child(col)
	web.add_to_group("ground")
	add_child(web)
	web.create_tween().tween_callback(web.queue_free).set_delay(60.0)

func _exit_tree() -> void:
	RenderingServer.set_default_clear_color(PAPER)

func _physics_process(delta: float) -> void:
	var down: bool = player.position.y > 760.0 and player.position.x < 1900.0
	dark = move_toward(dark, 1.0 if down else 0.0, delta * 1.5)
	RenderingServer.set_default_clear_color(PAPER.lerp(CELLAR, dark))
	for s in spiders:
		s.wait -= delta
		if s.state == "listen" and s.wait <= 0.0:
			s.state = "run"
			s.from = s.pos.x
		elif s.state == "run":
			s.pos.x = move_toward(s.pos.x, s.target, 240.0 * delta)
			if s.pos.x == s.target:
				s.state = "sleep"
				if minf(s.from, s.pos.x) < level.GAP[0] and maxf(s.from, s.pos.x) > level.GAP[1]:
					make_web()
		if tangled == 0 and s.wait <= 0.0 and (s.state != "run" or s.hunt) and player.marker == null and player.position.distance_to(s.pos) < 34:
			tangled = 5
			player.velocity = Vector2.ZERO
			player.set_physics_process(false)

	var floor_now := player.is_on_floor()
	var on_pebbles := false
	for p in level.PEBBLES:
		on_pebbles = on_pebbles or (floor_now and player.position.x > p[0] and player.position.x < p[1])
	step_t -= delta
	if on_pebbles and step_t <= 0.0 and (was_air or absf(player.velocity.x) > 20):
		noise(player.position, 500.0)
		step_t = 0.4
	elif floor_now and was_air:
		noise(player.position, 300.0)
	was_air = not floor_now
	if player.charge > 0 and player.charge < player.CHARGE_TIME and step_t <= 0.0:
		noise(player.position, 250.0 + 600.0 * player.charge)
		step_t = 0.3

	for item in buttons:
		if item.vel == Vector2.ZERO and item.pos.y >= (level.FLOOR -11) and item.pos.y <= level.FLOOR:
			continue
		item.vel.y += 1400.0 * delta
		var old: Vector2 = item.pos
		item.pos += item.vel * delta
		var left: float = level.DOOR_X + 30 if is_instance_valid(door) else level.UT_MIN_X + 20.0
		item.pos.x = clampf(item.pos.x, left, level.END_X - 20.0)
		var over_gap: bool = item.pos.x > level.GAP[0] and item.pos.x < level.GAP[1]
		if old.y <= (level.FLOOR -10) and item.pos.y >= (level.FLOOR -10) and (not over_gap or is_instance_valid(web)):
			item.pos.y = (level.FLOOR -10)
			item.vel = Vector2.ZERO
			noise(item.pos, 1400.0, false)
		elif item.pos.y > level.FLOOR + 300:
			item.pos = level.BUTTON
			item.vel = Vector2.ZERO

	for r in rings.duplicate():
		r.r += 1400.0 * delta
		if r.r >= r.max:
			rings.erase(r)
	queue_redraw()

func _draw() -> void:
	for r in rings:
		draw_arc(r.pos, r.r, 0, TAU, 64, Color(PAPER, 0.35 * dark * (1.0 - r.r / r.max)), 2.0)
	for p in level.PEBBLES:
		for i in int((p[1] - p[0]) / 14):
			draw_circle(Vector2(p[0] + 7 + i * 14, (level.FLOOR -1) - i % 3), 4 + i % 2 * 2, Color(INK, 0.55))
	if is_instance_valid(web):
		draw_line(Vector2(level.GAP[0], (level.FLOOR +1)), Vector2(level.GAP[1], (level.FLOOR +1)), Color(INK, 0.45), 2.0)
	for s in spiders:
		if s.state == "run" and s.pos.x < level.GAP[1] and s.from > level.GAP[0]:
			draw_line(Vector2(minf(s.from, level.GAP[1]), (level.FLOOR +1)), Vector2(maxf(s.pos.x, level.GAP[0]), (level.FLOOR +1)), Color(INK, 0.45), 2.0)
		var lift := 8.0 if s.state == "listen" else 0.0
		for i in 8:
			var side := -1.0 if i < 4 else 1.0
			var knee: Vector2 = s.pos + Vector2(side * (16 + i % 4 * 6), -14 - lift + i % 4 * 4)
			draw_polyline(PackedVector2Array([s.pos, knee, Vector2(knee.x + side * 6, level.FLOOR - lift * (i % 2))]), INK, 2.0)
		for i in 12:
			draw_circle(s.pos + Vector2.from_angle(i * 2.4) * (i % 4 * 2), 11, INK)
	var shown: Array = buttons.map(func(item): return item.pos)
	if held:
		shown.append(player.position + Vector2(player.facing * 14, -4))
	for at in shown:
		draw_circle(at, 10, Color(0.93, 0.84, 0.62))
		draw_arc(at, 10, 0, TAU, 20, INK, 2.0)
		for i in 4:
			draw_circle(at + Vector2.from_angle(i * TAU / 4 + 0.8) * 4, 1.5, INK)
	draw_rect(Rect2(level.KIT + Vector2(-30, -22), Vector2(60, 32)), INK, false, 3.0)
	draw_line(level.KIT + Vector2(-10, -22), level.KIT + Vector2(14, -60), INK, 2.0)
	if is_instance_valid(door):
		draw_rect(Rect2(level.DOOR_X - 20, level.FLOOR - 550, 40, 550), Color(INK, 0.15))
		draw_rect(Rect2(level.DOOR_X - 20, level.FLOOR - 550, 40, 550), INK, false, 3.0)
		for i in 3:
			var hole := Vector2(level.DOOR_X, level.FLOOR - 150 + i * 45)
			draw_circle(hole, 10, Color(0.93, 0.84, 0.62) if i < sewn else Color(INK, 0.25))
	if tangled > 0:
		for i in 5:
			draw_line(player.position + Vector2(-22, -20 + i * 10), player.position + Vector2(22, -10 + i * 8), Color(INK, 0.6), 2.0)
		draw_string(ThemeDB.fallback_font, player.position + Vector2(-50, -50), "Space x%d" % tangled, HORIZONTAL_ALIGNMENT_LEFT, -1, 20, INK)
