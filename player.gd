extends CharacterBody2D


signal cut(from: Vector2, to: Vector2)
signal died
signal burst(at: Vector2)

const CHARGE_TIME := 1.2    # how long to hold L
const CHARGE_SLOW := 0.35   # speed while charging
var has_burst := false
var sprite: Texture2D      # sprites/heroine.png, if you draw one (16x24 px)
var facing := 1.0
var charge := 0.0

const SPEED := 330.0
const ACCEL := 2800.0
const JUMP := -620.0
const GRAVITY := 1700.0
const FALL_GRAVITY := 2400.0
const COYOTE := 0.1
const BUFFER := 0.12
const LINE_TIME := 4.0
const HALF := Vector2(0, 24)
const MAX_LINE := 350.0   # how far the spirit can go from the body
const STEP_UP := 18.0
const SLIDE_SPEED := 420.0
const HANG_TIME := 0.5   # time at full length before the line snaps

var spawn := Vector2.ZERO
var kill_y := 900.0
var coyote := 0.0
var buffer := 0.0
var marker = null
var can_return := true
var returning := false
var hang := 0.0
var line: StaticBody2D
var line_a := Vector2.ZERO
var line_b := Vector2.ZERO

func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST   # sharp pixels
	if FileAccess.file_exists("res://sprites/heroine.png"):
		var image := Image.load_from_file(ProjectSettings.globalize_path("res://sprites/heroine.png"))
		sprite = ImageTexture.create_from_image(image)
	floor_max_angle = deg_to_rad(55)
	var col := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = Vector2(28, 48)
	col.shape = shape
	add_child(col)

func _unhandled_input(event: InputEvent) -> void:
	if not (event is InputEventKey) or event.echo:
		return
	var key: int = event.physical_keycode
	if key == KEY_SPACE:
		if event.pressed:
			buffer = BUFFER
		elif velocity.y < 0:
			velocity.y *= 0.45
	elif event.pressed and key == KEY_K:
		keyframe()
	elif event.pressed and key == KEY_R:
		get_tree().reload_current_scene()

# First press leaves the body behind, second press returns to it
func keyframe() -> void:
	if returning:
		return
	if marker == null:
		if can_return:
			marker = position
	elif can_return:
		var from := position
		var to: Vector2 = marker
		marker = null
		can_return = false
		returning = true
		velocity = Vector2.ZERO
		cut.emit(from, to)
		var tween := create_tween()
		tween.tween_property(self, "position", to, 0.12)
		await tween.finished
		make_line(from + HALF, to + HALF)
		returning = false
		coyote = COYOTE

# Too long at full length: back to the body, no line
func snap_back() -> void:
	var to: Vector2 = marker
	marker = null
	hang = 0.0
	can_return = false
	returning = true
	velocity = Vector2.ZERO
	var tween := create_tween()
	tween.tween_property(self, "position", to, 0.12)
	await tween.finished
	returning = false

# The return path becomes a one-way ink platform
func make_line(a: Vector2, b: Vector2) -> void:
	if is_instance_valid(line):
		line.queue_free()
	if a.distance_to(b) < 10:
		return
	line_a = a
	line_b = b
	line = StaticBody2D.new()
	line.top_level = true
	line.position = (a + b) / 2 + Vector2(0, 5)
	var angle := (b - a).angle()
	if absf(angle) > PI / 2:
		angle -= PI * signf(angle)
	line.rotation = angle
	var shape := RectangleShape2D.new()
	shape.size = Vector2(a.distance_to(b), 8)
	var col := CollisionShape2D.new()
	col.shape = shape
	col.one_way_collision = true
	line.add_child(col)
	var ink := Line2D.new()
	ink.points = PackedVector2Array([Vector2(-shape.size.x / 2, 0), Vector2(shape.size.x / 2, 0)])
	ink.width = 7
	ink.default_color = Color(0.1, 0.1, 0.12)
	line.add_child(ink)
	add_child(line)
	var fade := line.create_tween()
	fade.tween_property(line, "modulate:a", 0.0, LINE_TIME).set_ease(Tween.EASE_IN)
	fade.tween_callback(line.queue_free)

func _physics_process(delta: float) -> void:
	queue_redraw()
	if returning:
		return
	var dir := float(Input.is_physical_key_pressed(KEY_D)) - float(Input.is_physical_key_pressed(KEY_A))
	# hold L on the ground to charge; you move slowly and cannot jump
	if has_burst and marker == null and is_on_floor() and Input.is_physical_key_pressed(KEY_L):
		dir *= CHARGE_SLOW
		buffer = 0.0
		var before := charge
		charge += delta
		if before < CHARGE_TIME and charge >= CHARGE_TIME:
			burst.emit(position)
	else:
		charge = 0.0
	if dir != 0:
		facing = dir
	velocity.x = move_toward(velocity.x, dir * SPEED, ACCEL * delta)
	velocity.y += (GRAVITY if velocity.y < 0 else FALL_GRAVITY) * delta
	coyote = COYOTE if is_on_floor() else coyote - delta
	buffer -= delta
	if buffer > 0 and coyote > 0:
		velocity.y = JUMP
		buffer = 0.0
		coyote = 0.0
	if marker == null:
		hang = 0.0
	elif position.distance_to(marker) >= MAX_LINE - 1.0:
		velocity.y = minf(velocity.y, 0.0)   # no falling at full length
	move_and_slide()
	if marker != null and position.distance_to(marker) > MAX_LINE:
		var out: Vector2 = (position - marker).normalized()
		position = marker + out * MAX_LINE
		velocity -= out * maxf(velocity.dot(out), 0.0)
	# counts up over the whole trip, so stepping back and forth does not reset it
	if marker != null and position.distance_to(marker) >= MAX_LINE - 1.0:
		hang += delta
		if hang >= HANG_TIME:
			snap_back()
			return
	step_onto_line()
	for i in get_slide_collision_count():
		var c := get_slide_collision(i)
		if c.get_normal().y < -0.7 and c.get_collider().is_in_group("ground"):
			can_return = true
	if position.y > kill_y:
		die()


# Lift the player if the feet are just below the line
func step_onto_line() -> void:
	if not is_instance_valid(line) or velocity.y < 0:
		return
	var dx := line_b.x - line_a.x
	var dy := line_b.y - line_a.y
	# too steep to stand on (over about 48 degrees): slide down it
	if absf(dy) > absf(dx) * 1.1 and absf(dx) > 10.0:
		var along := Vector2(dx, dy).normalized()
		var n := along.orthogonal()
		if n.y > 0:
			n = -n   # the upper side of the line
		var rel := position - (line_a + Vector2(0, 5))
		var gap := rel.dot(n)
		var touch := 14.0 * absf(n.x) + HALF.y * absf(n.y) + 4.0   # body edge on the line, not inside it
		var run := rel.dot(along)   # distance down the line, the body may stick out above its top
		if run >= -HALF.y - 10.0 and run <= Vector2(dx, dy).length() and gap > -8.0 and gap <= touch + 6.0:
			position += n * (touch - gap)
			velocity = along * signf(dy) * SLIDE_SPEED
		return
	if absf(dy) > absf(dx) * 1.4:
		return
	if position.x < minf(line_a.x, line_b.x) - 22 or position.x > maxf(line_a.x, line_b.x) + 22:
		return
	var t := clampf((position.x - line_a.x) / dx, 0.0, 1.0)
	var surface := lerpf(line_a.y, line_b.y, t) + 5.0 - 4.0 * Vector2(dx, dy).length() / absf(dx)

	surface -= minf(14.0 * absf(dy / dx), 14.0)
	var depth := position.y + HALF.y - surface
	if depth > 0 and depth <= STEP_UP:
		position.y -= depth + 0.5
		velocity.y = 0.0
		coyote = COYOTE

# Back to the last checkpoint
func die() -> void:
	position = spawn
	velocity = Vector2.ZERO
	marker = null
	can_return = true
	if is_instance_valid(line):
		line.queue_free()
	died.emit()

func _draw() -> void:
	if charge > 0 and charge < CHARGE_TIME:
		draw_circle(Vector2.ZERO, 170.0 * charge / CHARGE_TIME, Color(0.85, 0.25, 0.3, 0.25))
	var ink := Color(0.1, 0.1, 0.12)
	if marker == null:
		draw_body(Vector2.ZERO, ink)
	else:
		var far: float = position.distance_to(marker) / MAX_LINE
		draw_line(marker - position, Vector2.ZERO, Color(0.85, 0.25, 0.3, far), 2.0 if hang == 0.0 or fmod(hang, 0.12) < 0.06 else 6.0)   # redder near the limit
		draw_body(marker - position, ink)
		draw_body(Vector2.ZERO, Color(0.45, 0.45, 0.5, 0.45))

func draw_body(at: Vector2, color: Color) -> void:
	if sprite != null:   # drawn facing right, mirrored when going left
		draw_set_transform(at, 0.0, Vector2(facing, 1))
		var tint := Color(1, 1, 1, color.a)
		draw_texture_rect(sprite, Rect2(-16, -24, 32, 48), false, tint)
		draw_set_transform(Vector2.ZERO)
		return
	draw_rect(Rect2(at + Vector2(-14, -8), Vector2(28, 32)), color, false, 3.0)
	draw_circle(at + Vector2(0, -16), 11, color)
