@tool
extends Node2D


func _ready():
	$MazeSpeed.speed_fast = true
	$MazeSpeed/MazeSPR.frame = 1
