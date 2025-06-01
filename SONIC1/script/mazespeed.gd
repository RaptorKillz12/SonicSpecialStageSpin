extends Node2D

@onready var Sprite = $MazeSPR
@onready var Anim = $MazeSPR/MazeAnim

@export var speed_fast := true

var can_touch := true

var maze_fast := 0.0
var maze_slow := 0.0
var maze_speed := 0.0

const hit_sfx = preload("res://SONIC1/audio/sfx/Hit Reverse.wav")


func _ready():
	maze_fast = 0.703125
	maze_slow = 0.3515625

	can_touch = true
	if speed_fast:
		Anim.play("Up")
	else:
		Anim.play("Down")


func _process(delta):
	var ang = get_parent().get_parent().get_parent().maze_angle
	maze_speed = get_parent().get_parent().get_parent().maze_speed
	Sprite.rotation = ang


func _on_maze_area_body_entered(body):
	if body is Player:
		if can_touch:
			can_touch = false
			if speed_fast && maze_speed == maze_slow:
				get_parent().get_parent().get_parent().maze_speed = maze_fast
				speed_fast = false
				Anim.play("Down")
				AudioBus.emit_signal("audio_send", "SFX_5", hit_sfx)
			elif !speed_fast && maze_speed == maze_fast:
				get_parent().get_parent().get_parent().maze_speed = maze_slow
				speed_fast = true
				Anim.play("Up")
				AudioBus.emit_signal("audio_send", "SFX_5", hit_sfx)
			await get_tree().create_timer(0.75).timeout
			can_touch = true
