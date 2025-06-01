extends Node2D

@onready var Sprite = $ReverseSPR
@onready var Anim = $ReverseSPR/ReverseAnim
#@onready var Collision = $ReverseArea/ReverseAreaCol

var hit_sfx = preload("res://SONIC1/audio/sfx/Hit Reverse.wav")

var can_touch = true


func _ready():
	can_touch = true


func _process(delta):
	var ang = get_parent().get_parent().maze_angle
	Sprite.rotation = ang


func _on_reverse_area_body_entered(body):
	if body is Player:
		if can_touch:
			can_touch = false
			Anim.play("Hit")
			AudioBus.emit_signal("audio_send", "SFX_5", hit_sfx)
			get_parent().get_parent().rotation_dir *= -1
			await get_tree().create_timer(0.75).timeout ## FIX?
			can_touch = true
