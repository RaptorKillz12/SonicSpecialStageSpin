@tool
extends Node2D


func _ready():
	$Diamond.hit_amount = 0
	$Diamond/DiamondSPR.frame = 0
