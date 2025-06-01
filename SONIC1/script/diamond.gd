extends Node2D

@onready var Sprite = $DiamondSPR
@onready var Color_Anim = $DiamondSPR/DiamondColorAnim

@export var hit_amount := 3

var is_active := false
var can_touch := true
var is_overlapping := false

var player_ob

const hit_sfx = preload("res://SONIC1/audio/sfx/Diamonds.wav")


func _ready():
	match hit_amount:
		3:
			Color_Anim.play("Blue")
		2:
			Color_Anim.play("Green")
		1:
			Color_Anim.play("Yellow")
		0:
			Color_Anim.play("Pink")


func _process(delta):
	var ang = get_parent().get_parent().get_parent().maze_angle
	Sprite.rotation = ang
	if is_active:
		hit_diamond()
	if player_ob != null:
		if player_ob.diamond_timer == 0:
			is_active = true
		else:
			is_active = false


func _on_diamond_area_body_entered(body):
	if body is Player:
		player_ob = body
		is_overlapping = true
#		player_ob.diamond_timer = 20


func _on_diamond_area_body_exited(body):
	if body is Player:
		player_ob = body
		is_overlapping = false


func hit_diamond():
	if is_overlapping && can_touch:
		Color_Anim.play("Hit")
		can_touch = false
		hit_amount -= 1
		AudioBus.emit_signal("audio_send", "SFX_1", hit_sfx)
		await get_tree().create_timer(0.2667).timeout
		match hit_amount:
			2:
				Color_Anim.play("Green")
			1:
				Color_Anim.play("Yellow")
			0:
				Color_Anim.play("Pink")
			-1:
				queue_free()
		can_touch = true
	else: return
