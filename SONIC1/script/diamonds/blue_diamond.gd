@tool
extends Node2D


func _ready():
	$Diamond.hit_amount = 3
	$Diamond/DiamondSPR.frame = 3
