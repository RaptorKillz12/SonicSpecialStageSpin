@tool
extends Node2D


func _ready():
	$Diamond.hit_amount = 2
	$Diamond/DiamondSPR.frame = 2
