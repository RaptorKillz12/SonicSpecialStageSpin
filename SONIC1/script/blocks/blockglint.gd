@tool
extends Node2D

@export var numb := 0


func _ready():
	get_child(0).get_child(0).frame_block_color = numb
#	$BlueBlock/Block.frame_block_color = numb
