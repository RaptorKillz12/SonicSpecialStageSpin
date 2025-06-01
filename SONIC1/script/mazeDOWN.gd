@tool
extends Node2D


func _ready():
	$MazeSpeed.speed_fast = false
	$MazeSpeed/MazeSPR.frame = 2
