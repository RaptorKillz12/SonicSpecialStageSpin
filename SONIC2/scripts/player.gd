extends Node2D

@export var char_enabled := true

@onready var Shadow = $Shadow
var Rotation_Point

const SONIC := preload("res://SONIC2/sprites/player/Sonic.tscn")
const TAILS := preload("res://SONIC2/sprites/player/Tails.tscn")
const KNUX := preload("res://SONIC2/sprites/player/Knux.tscn")

const TOP_SPEED := 0.085
const ACCEL := 0.4
const GRAV := 0.5

var move_mode := "normal"
var speed := 0.0
var fall_speed := 0.0

var jump_vel := Vector2(0, 0)
var is_jumping := false

var Player_sprite : Sprite2D
var Player_animation : AnimationPlayer

var count := 0.0
var waitcount : int

var angle := PI/2
var visual_angle := PI/2
var shadow_angle := PI/2


func _ready():
	Player_sprite = $Sonic
	Player_animation = $Sonic/SonicAnim
	Rotation_Point = get_parent().get_child(1)
	set_skin()


func _process(delta):
	if !char_enabled:
		return

	if move_mode != "fall" && !is_jumping:
		if Input.is_action_pressed("Left"):
			speed = move_toward(speed, -TOP_SPEED, delta * ACCEL)
			count += speed
		elif Input.is_action_pressed("Right"):
			speed = move_toward(speed, TOP_SPEED, delta * ACCEL)
			count += speed
		else:
			speed = move_toward(speed, 0, delta * ACCEL)
			count += speed
		count = fmod(count + 2*PI, 2*PI)

		position.x = sin(count)*88 + 128.0
		position.y = cos(count)*96 + 70.0
	else:
		count

	if move_mode != "fall":
		jump()

	slide_fall()
	Shadow.position.x = 0
	Shadow.position.y = (g(position)) - self.position.y

	if move_mode != "fall" && !is_jumping:
		angle = fmod(get_angle_to(Rotation_Point.global_position) + PI, 2*PI)
		visual_angle = angle
	shadow_angle = fmod(Shadow.get_angle_to(Rotation_Point.global_position) + PI, 2*PI)


	if Player_animation != null:
		if is_jumping:
			Player_animation.play("Jump")
		else:
			set_spr_angle()
	set_shd_angle()

	if Global.current_character == 2:
		tail()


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
			Player_animation = insta.get_node("KnucklesAnim")


var waitcount_init := 60
func slide_fall():
	if angle > PI && angle < 2*PI:
		if waitcount >0:
			if speed == 0:
				waitcount -= 2
			else:
				waitcount -= 1
		if waitcount <= 0:
			move_mode = "fall"
	elif angle < 3*PI/8 && move_mode != "fall":
		if speed == 0:
			if waitcount >0:
				waitcount -= 2
			if waitcount <= 0:
				move_mode = "slide_left"
		else:
			waitcount = waitcount_init
			move_mode = "normal"
	elif angle > 5*PI/8 && move_mode != "fall":
		if speed == 0:
			if waitcount >0:
				waitcount -= 2
			if waitcount <= 0:
				move_mode = "slide_right"
		else:
			waitcount = waitcount_init
			move_mode = "normal"
	else:
		waitcount = waitcount_init
		move_mode = "normal"

	match move_mode:
		"normal":
			fall_speed = 0
			return
		"fall":
			speed = 0
			fall_speed += GRAV
			position.y += fall_speed
			if Input.is_action_pressed("Left"):
				position.x -= 2.0
			elif Input.is_action_pressed("Right"):
				position.x += 2.0
			if position.y > f(position):
				count = -fmod(get_angle_to(Rotation_Point.global_position) + PI, 2*PI)+PI/2
				move_mode = "normal"
			visual_angle = move_toward(visual_angle, PI/2, 0.1)
		"slide_left":
			fall_speed = 0
			count -= 0.02
		"slide_right":
			fall_speed = 0
			count += 0.02


func jump():
	if Input.is_action_just_pressed("Jump") && !is_jumping:
		AudioBus.emit_signal("audio_send", "SFX_4", AudioBus.JumpSFX)
		jump_vel = Vector2(cos(angle)*4.5, sin(angle)*10.0)
		if Input.is_action_pressed("Left"):
			jump_vel.x += 0.8
		elif Input.is_action_pressed("Right"):
			jump_vel.x -= 0.8
		is_jumping = true
		speed = 0
		waitcount = waitcount_init
		move_mode = "normal"
	position.x -= jump_vel.x
	position.y -= jump_vel.y
	if is_jumping:
		jump_vel.y -= GRAV/1.6
		if position.y > f(position):
			count = -fmod(get_angle_to(Rotation_Point.global_position) + PI, 2*PI)+PI/2
			is_jumping = false
			jump_vel = Vector2.ZERO


func f(pos: Vector2):
	if pos.x < 24 or pos.x > 232:
		return 30
	else:
		return 128*sqrt(1-pow((pos.x-128)/104, 2))+30


func g(pos: Vector2):
	if pos.x < 24 or pos.x > 232:
		return 40
	else:
		return 128*sqrt(1-pow((pos.x-128)/92, 2))+64


func set_spr_angle():
	## Sonic/Player
	if visual_angle >= 0 and visual_angle < PI/8:
		Player_animation.play("90Angle")
	elif visual_angle >= PI/8 and visual_angle < 3*PI/8:
		Player_animation.play("45Angle")
	elif visual_angle >= 3*PI/8 and visual_angle < 5*PI/8:
		Player_animation.play("0Angle")
	elif visual_angle >= 5*PI/8 and visual_angle < 7*PI/8:
		Player_animation.play("315Angle")
	elif visual_angle >= 7*PI/8 and visual_angle < 9*PI/8:
		Player_animation.play("270Angle")
	elif visual_angle >= 9*PI/8 and visual_angle < 11*PI/8:
		Player_animation.play("225Angle")
	elif visual_angle >= 11*PI/8 and visual_angle < 13*PI/8:
		Player_animation.play("180Angle")
	elif visual_angle >= 13*PI/8 and visual_angle < 15*PI/8:
		Player_animation.play("135Angle")
	else:
		Player_animation.play("90Angle")


func tail():
	var TailsAnim = Player_sprite.get_node("Tails_Tail/Tails_TailAnim")
	if TailsAnim != null:
		if is_jumping:
			#TailsAnim.play("Jump")
			TailsAnim.get_parent().visible = false
			return
		else:
			TailsAnim.get_parent().visible = true
		if visual_angle >= 0 and visual_angle < PI/8:
			TailsAnim.play("90Angle")
		elif visual_angle >= PI/8 and visual_angle < 3*PI/8:
			TailsAnim.play("45Angle")
		elif visual_angle >= 3*PI/8 and visual_angle < 5*PI/8:
			TailsAnim.play("0Angle")
		elif visual_angle >= 5*PI/8 and visual_angle < 7*PI/8:
			TailsAnim.play("315Angle")
		elif visual_angle >= 7*PI/8 and visual_angle < 9*PI/8:
			TailsAnim.play("270Angle")
		elif visual_angle >= 9*PI/8 and visual_angle < 11*PI/8:
			TailsAnim.play("225Angle")
		elif visual_angle >= 11*PI/8 and visual_angle < 13*PI/8:
			TailsAnim.play("180Angle")
		elif visual_angle >= 13*PI/8 and visual_angle < 15*PI/8:
			TailsAnim.play("135Angle")
		else:
			TailsAnim.play("90Angle")


func set_shd_angle():
	## Shadow graphic
	if shadow_angle >= 0 and shadow_angle < 3*PI/16:
		Shadow.frame = 29
		Shadow.flip_h = true
		Shadow.offset = Vector2(24.0, -24.0)
	elif shadow_angle >= PI/8 and shadow_angle < 3*PI/8:
		Shadow.frame = 19
		Shadow.flip_h = true
		Shadow.offset = Vector2(15.0, -10.0)
	elif shadow_angle >= 3*PI/8 and shadow_angle < 5*PI/8:
		Shadow.frame = 9
		Shadow.flip_h = false
		Shadow.offset = Vector2(0.0, 0.0)
	elif shadow_angle >= 5*PI/8 and shadow_angle < 13*PI/16:
		Shadow.frame = 19
		Shadow.flip_h = false
		Shadow.offset = Vector2(-15.0, -10.0)
	elif shadow_angle >= 13*PI/16 and shadow_angle < 19*PI/15:
		Shadow.frame = 29
		Shadow.flip_h = false
		Shadow.offset = Vector2(-24.0, -24.0)
	elif shadow_angle >= 9*PI/8 and shadow_angle < 11*PI/8:
		Shadow.frame = 19
		Shadow.flip_h = false
		Shadow.offset = Vector2(-15.0, -10.0)
	elif shadow_angle >= 11*PI/8 and shadow_angle < 13*PI/8:
		Shadow.frame = 9
		Shadow.flip_h = false
		Shadow.offset = Vector2(0.0, 0.0)
	elif shadow_angle >= 13*PI/8 and shadow_angle < 29*PI/16:
		Shadow.frame = 19
		Shadow.flip_h = true
		Shadow.offset = Vector2(15.0, -10.0)
	else:
		Shadow.frame = 29
		Shadow.flip_h = true
		Shadow.offset = Vector2(24.0, -24.0)
