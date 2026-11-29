extends Node2D
## Sonic 4 Episode I - 2D Special Stage prototype.
## The maze rotates beneath a fixed runner to simulate the spherical stage.

const STAGE_CENTER := Vector2(480.0, 360.0)
const OUTER_RADIUS := 255.0
const INNER_RADIUS := 54.0
const RING_COUNT := 18
const STAGE_TIME := 90.0
const SEGMENTS := 24

var stage_rotation := 0.0
var rotation_speed := 2.15
var time_left := STAGE_TIME
var rings_collected := 0
var emerald_collected := false
var stage_finished := false
var hit_flash := 0.0
var sonic_angle := PI * 0.5
var ring_angles: Array[float] = []
var ring_taken: Array[bool] = []
var blocked_segments: Array[int] = [2, 3, 8, 9, 14, 19, 20]
var message := "COLLECT 18 RINGS TO REACH THE EMERALD"

func _ready() -> void:
	for i in range(RING_COUNT):
		ring_angles.append(TAU * float(i) / float(RING_COUNT))
		ring_taken.append(false)
	set_process(true)
	queue_redraw()

func _process(delta: float) -> void:
	if stage_finished:
		queue_redraw()
		return

	var direction := Input.get_axis("Left", "Right")
	stage_rotation += direction * rotation_speed * delta
	sonic_angle = PI * 0.5
	time_left = maxf(0.0, time_left - delta)
	if time_left <= 0.0:
		stage_finished = true
		message = "TIME UP - PRESS ENTER TO RESTART"

	# The world rotates under Sonic. Convert each ring's world angle into
	# the fixed runner's local contact angle.
	for i in range(RING_COUNT):
		if ring_taken[i]:
			continue
		var world_angle := wrapf(ring_angles[i] + stage_rotation, 0.0, TAU)
		if absf(angle_difference(world_angle, sonic_angle)) < 0.105:
			ring_taken[i] = true
			rings_collected += 1
			if rings_collected >= RING_COUNT:
				message = "ALL RINGS! THE EMERALD IS UNLOCKED"

	if rings_collected >= RING_COUNT and not emerald_collected:
		if absf(angle_difference(wrapf(stage_rotation, 0.0, TAU), 0.0)) < 0.07:
			emerald_collected = true
			stage_finished = true
			message = "CHAOS EMERALD FOUND!"
	if hit_flash > 0.0:
		hit_flash = maxf(0.0, hit_flash - delta)
	queue_redraw()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Enter") and stage_finished:
		_reset_stage()
	elif event.is_action_pressed("Back"):
		_reset_stage()

func _reset_stage() -> void:
	stage_rotation = 0.0
	time_left = STAGE_TIME
	rings_collected = 0
	emerald_collected = false
	stage_finished = false
	message = "COLLECT 18 RINGS TO REACH THE EMERALD"
	for i in range(RING_COUNT):
		ring_taken[i] = false

func _draw() -> void:
	_draw_background()
	_draw_sphere_maze()
	_draw_rings()
	_draw_emerald()
	_draw_sonic()
	_draw_hud()

func _draw_background() -> void:
	draw_rect(Rect2(Vector2.ZERO, Vector2(960, 672)), Color("#07142c"))
	for i in range(34):
		var p := Vector2(fposmod(float(i * 173), 960.0), fposmod(float(i * 97), 672.0))
		draw_circle(p, 1.4, Color(0.45, 0.72, 1.0, 0.45))
	draw_circle(STAGE_CENTER, OUTER_RADIUS + 19.0, Color("#102b50"))
	draw_circle(STAGE_CENTER, OUTER_RADIUS + 12.0, Color("#1b5790"))

func _draw_sphere_maze() -> void:
	var points := PackedVector2Array()
	for i in range(SEGMENTS + 1):
		var a := TAU * float(i) / float(SEGMENTS)
		points.append(STAGE_CENTER + Vector2(cos(a), sin(a)) * OUTER_RADIUS)
	draw_colored_polygon(_circle_polygon(STAGE_CENTER, OUTER_RADIUS), Color("#167b9b"))
	draw_arc(STAGE_CENTER, OUTER_RADIUS, 0.0, TAU, 96, Color("#8cecff"), 5.0, true)

	# Concentric bands and radial seams create a tiled spherical-maze look.
	for band in range(1, 5):
		var radius := lerpf(INNER_RADIUS, OUTER_RADIUS, float(band) / 5.0)
		draw_arc(STAGE_CENTER, radius, 0.0, TAU, 96, Color("#76d6d5"), 3.0, true)
	for i in range(SEGMENTS):
		var a := TAU * float(i) / float(SEGMENTS) + stage_rotation
		var p1 := STAGE_CENTER + Vector2(cos(a), sin(a)) * INNER_RADIUS
		var p2 := STAGE_CENTER + Vector2(cos(a), sin(a)) * OUTER_RADIUS
		var tile_color := Color("#b0d8a4") if i % 2 == 0 else Color("#8fc58e")
		if i in blocked_segments:
			tile_color = Color("#e85d58")
		draw_line(p1, p2, tile_color, 7.0, true)
		if i % 3 == 0:
			var mid := STAGE_CENTER + Vector2(cos(a + 0.055), sin(a + 0.055)) * 166.0
			draw_circle(mid, 5.0, Color("#f5e6a5"))
	draw_circle(STAGE_CENTER, INNER_RADIUS, Color("#f4d86b"))
	draw_circle(STAGE_CENTER, 23.0, Color("#fff0a1"))
	draw_circle(STAGE_CENTER, 11.0, Color("#fffbe0"))

func _draw_rings() -> void:
	for i in range(RING_COUNT):
		if ring_taken[i]:
			continue
		var a := ring_angles[i] + stage_rotation
		var radius := 208.0 if i % 2 == 0 else 157.0
		var p := STAGE_CENTER + Vector2(cos(a), sin(a)) * radius
		draw_arc(p, 9.0, 0.0, TAU, 24, Color("#ffe34d"), 4.0, true)
		draw_arc(p, 5.0, 0.0, TAU, 24, Color("#fff7b0"), 1.5, true)

func _draw_emerald() -> void:
	if emerald_collected:
		return
	var unlocked := rings_collected >= RING_COUNT
	var color := Color("#58ffb0") if unlocked else Color("#54727b")
	var diamond := PackedVector2Array([
		STAGE_CENTER + Vector2(0, -22),
		STAGE_CENTER + Vector2(17, 0),
		STAGE_CENTER + Vector2(0, 22),
		STAGE_CENTER + Vector2(-17, 0)
	])
	draw_colored_polygon(diamond, color)
	draw_polyline(PackedVector2Array([diamond[0], diamond[1], diamond[2], diamond[3], diamond[0]]), Color.WHITE, 2.0, true)

func _draw_sonic() -> void:
	# Temporary original vector runner placeholder; replace with licensed/user-provided sprite.
	var p := STAGE_CENTER + Vector2(0, OUTER_RADIUS + 25.0)
	draw_circle(p + Vector2(0, 4), 17.0, Color(0, 0, 0, 0.3))
	draw_circle(p, 15.0, Color("#0877ed"))
	draw_circle(p + Vector2(-2, -12), 10.0, Color("#f2c7a0"))
	draw_circle(p + Vector2(1, -16), 10.0, Color("#0862d2"))
	draw_line(p + Vector2(-8, 10), p + Vector2(-19, 18), Color("#f5f5f5"), 5.0, true)
	draw_line(p + Vector2(8, 10), p + Vector2(18, 18), Color("#f5f5f5"), 5.0, true)
	draw_line(p + Vector2(-5, 16), p + Vector2(-15, 23), Color("#e83c35"), 6.0, true)
	draw_line(p + Vector2(6, 16), p + Vector2(17, 23), Color("#e83c35"), 6.0, true)

func _draw_hud() -> void:
	draw_rect(Rect2(18, 16, 924, 70), Color(0.015, 0.04, 0.10, 0.88))
	draw_string(ThemeDB.fallback_font, Vector2(34, 44), "SONIC 4 EPISODE I  |  SPECIAL STAGE 1", HORIZONTAL_ALIGNMENT_LEFT, -1, 21, Color("#ffffff"))
	draw_string(ThemeDB.fallback_font, Vector2(34, 72), "RINGS  %02d / %02d" % [rings_collected, RING_COUNT], HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("#ffe34d"))
	draw_string(ThemeDB.fallback_font, Vector2(760, 72), "TIME  %02d" % int(ceil(time_left)), HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("#ffffff"))
	draw_string(ThemeDB.fallback_font, Vector2(210, 640), message, HORIZONTAL_ALIGNMENT_CENTER, 640, 17, Color("#ffffff"))
	draw_string(ThemeDB.fallback_font, Vector2(300, 666), "LEFT / RIGHT: ROTATE THE MAZE     ENTER: RESTART AFTER RESULT", HORIZONTAL_ALIGNMENT_CENTER, 520, 13, Color("#9bc9e8"))

func _circle_polygon(center: Vector2, radius: float) -> PackedVector2Array:
	var result := PackedVector2Array()
	for i in range(96):
		var a := TAU * float(i) / 96.0
		result.append(center + Vector2(cos(a), sin(a)) * radius)
	return result
