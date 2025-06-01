#@tool
extends Node2D

@onready var Sprite = $JumpSPR
@onready var Anim = $JumpSPR/JumpAnim
@onready var Collision = $JumpBody/JumpCol

@export var go_thru := false


func _ready():
	if !go_thru:
		Collision.disabled = false
		Anim.play("Normal")
	else:
		Collision.disabled = true
		Anim.play("Go Thru")


func _process(delta):
	var ang = get_parent().get_parent().maze_angle
	Sprite.rotation = ang

	var barrier_active = get_parent().get_parent().barrier_active
	if barrier_active && Anim.current_animation == "Go Thru":
		go_thru = false
		Collision.disabled = false
		Anim.play("Normal")
