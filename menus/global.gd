extends Node

var scene_manager: SceneManager

var current_filter := 0

var current_character := 0

var S1_Emerald := [0, 0, 0, 0, 0, 0, 0]

var end_ring_amount := 0
var get_emerald := false
var score := 0

signal transition(type)
