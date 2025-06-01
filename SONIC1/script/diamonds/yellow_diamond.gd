@tool
extends Node2D


func _ready():
	$Diamond.hit_amount = 1
	$Diamond/DiamondSPR.frame = 1
