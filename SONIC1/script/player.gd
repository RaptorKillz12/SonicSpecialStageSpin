extends CharacterBody2D
class_name Player

@onready var Collision = $PlayerCol
#@onready var Sprite = $Sonic
#@onready var Anim = $Sonic/SonicAnim
@onready var Camera = $Camera

@onready var VelLine = $DBugVel
@onready var NorthLine = $DBugNorth
@onready var GravLine = $DBugGrav

const SONIC := preload("res://SONIC1/sprites/player/sonic.tscn")
const TAILS := preload("res://SONIC1/sprites/player/tails.tscn")
const KNUX := preload("res://SONIC1/sprites/player/knuckles.tscn")

var Player_sprite : Sprite2D
var Player_animation : AnimationPlayer

const TOP_SPEED = 8.0
const ACCEL = 0.046875
const DEACCEL = 0.25
const GRAVITY = 0.1640625
const JUMP_FORCE = 6.5

var enabled = false

var is_colliding := false
var anim_speed := 0.0
var is_jump := false

var velocity_unrotated := Vector2.ZERO
var horiz_vel := Vector2.ZERO

var diamond_timer := 0


func _ready():
	VelLine.rotation = deg_to_rad(90)
	Player_sprite = $Sonic
	Player_animation = $Sonic/SonicAnim
	set_skin()
#	enabled = true


func _process(_delta):
	if diamond_timer > 0:
		diamond_timer -= 1


func _physics_process(delta):
	var ang = get_parent().maze_angle
	var ang_deg = rad_to_deg(ang)

	Collision.rotation = -ang

	if !enabled:
		return

	if !is_on_floor() and !is_on_ceiling() and !is_on_wall(): is_colliding = false
	else: is_colliding = true

	horizontal_movement(delta)
	gravity_move(delta)
	jump_vel()

	velocity = velocity.rotated(ang)
	move_and_slide()
	velocity = get_real_velocity()

	velocity = velocity.rotated(-ang)

	if Global.current_character == 2:
		tail(ang)

	VelLine.global_rotation = get_real_velocity().angle()
	VelLine.set_point_position(1, Vector2(get_real_velocity().length()/10, 0))
	NorthLine.global_rotation = 0
	var gravline_var =(get_real_velocity() * Vector2(1, 0).rotated(ang)).length()
	GravLine.set_point_position(1, Vector2(0, gravline_var/8))


func horizontal_movement(delta):
	var input_dir = Input.get_axis("Left", "Right")

	if input_dir == -1:
		Player_sprite.flip_h = true
#		if velocity.x > 0:
#			if is_colliding:
#				velocity.x = move_toward(get_real_velocity().x, 0, DEACCEL / delta)
#			else:
#				velocity.x = move_toward(get_real_velocity().x, 0, ACCEL / delta)
#		else:
#			velocity -= Vector2(ACCEL / delta, 0)
		velocity -= Vector2(ACCEL / delta, 0)
	elif input_dir == 1:
		Player_sprite.flip_h = false
#		if velocity.x < 0:
#			if is_colliding:
#				velocity.x = move_toward(velocity.x, 0, DEACCEL / delta)
#			else:
#				velocity.x = move_toward(velocity.x, 0, ACCEL / delta)
#		else:
#			velocity += Vector2(ACCEL / delta, 0)
		velocity += Vector2(ACCEL / delta, 0)
	else:
		if is_colliding:
			velocity.x = move_toward(velocity.x, 0, ACCEL / delta / 2)


func gravity_move(delta):
	var grav_vel = Vector2(0, GRAVITY / delta)
	velocity += grav_vel


func jump_vel():
	if is_jump == true:
		is_jump = false

	anim_speed = clamp(get_real_velocity().length()/400, 0.3, 1)
	if is_colliding:
		Player_animation.speed_scale = anim_speed
		if anim_speed > 0.95:
			Player_animation.play("Spin2")
		else:
			Player_animation.play("Spin1")
		if Input.is_action_just_pressed("Jump"):
			velocity.y = -JUMP_FORCE * 60
			velocity.x /= 2
			anim_speed = clamp(anim_speed+0.3, 0.4, 1)
			Player_animation.speed_scale = anim_speed
			AudioBus.emit_signal("audio_send", "SFX_4", AudioBus.JumpSFX)
			is_jump = true


func bumper_hit(bumper):
	var ang = get_parent().maze_angle
	var p = bumper.global_position.angle_to_point(global_position) - ang
	velocity.x = (7 * 60) * cos(p)
	velocity.y = (7 * 60) * sin(p)
	anim_speed = clamp(anim_speed+0.3, 0.4, 1)


func set_skin():
	Player_sprite.queue_free()
	Player_animation.queue_free()
	match Global.current_character:
		0:
			var insta = SONIC.instantiate()
			add_child(insta)
			Player_sprite = insta
			Player_animation = insta.get_node("SonicAnim")
		1:
			var insta = SONIC.instantiate()
			add_child(insta)
			Player_sprite = insta
			Player_animation = insta.get_node("SonicAnim")
		2:
			var insta = TAILS.instantiate()
			add_child(insta)
			Player_sprite = insta
			Player_animation = insta.get_node("TailsAnim")
		3:
			var insta = KNUX.instantiate()
			add_child(insta)
			Player_sprite = insta
			Player_animation = insta.get_node("KnuxAnim")


func tail(ang):
	var TailsAnim = Player_sprite.get_node("Tails_Tail/Tails_TailAnim")
	if TailsAnim != null:
		var angle = fmod(get_real_velocity().angle(), 2*PI) - ang
		if angle < 0:
			angle += 2*PI

		if get_real_velocity().length() < 2 and is_colliding:
			TailsAnim.play("Up")
			return
		if angle >= 0 and angle < PI/8:
			TailsAnim.play("Left")
		elif angle >= PI/8 and angle < 3*PI/8:
			TailsAnim.play("UpLeft")
		elif angle >= 3*PI/8 and angle < 5*PI/8:
			TailsAnim.play("Up")
		elif angle >= 5*PI/8 and angle < 7*PI/8:
			TailsAnim.play("UpRight")
		elif angle >= 7*PI/8 and angle < 9*PI/8:
			TailsAnim.play("Right")
		elif angle >= 9*PI/8 and angle < 11*PI/8:
			TailsAnim.play("DownRight")
		elif angle >= 11*PI/8 and angle < 13*PI/8:
			TailsAnim.play("Down")
		elif angle >= 13*PI/8 and angle < 15*PI/8:
			TailsAnim.play("DownLeft")
		else:
			TailsAnim.play("Left")
		#print(angle)
