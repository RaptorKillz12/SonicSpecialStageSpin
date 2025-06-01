extends Node2D

@onready var Sprite = $GoalSPR


func _ready():
	pass


func _process(delta):
	var ang = get_parent().get_parent().maze_angle
	Sprite.rotation = ang


func _on_goal_area_body_entered(body):
	if body is Player:
		get_parent().get_parent().goal = true
