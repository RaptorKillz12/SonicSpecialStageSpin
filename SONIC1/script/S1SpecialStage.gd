extends Node2D

#@onready var SSTileMap = $Main_Map
@onready var PlayerOBJ = $PlayerS1
@onready var Camera = $PlayerS1/Camera

@onready var Emerald = $Emeralds

const ROTATION_AMOUNT = PI/32
const MAZE_SPEED_SLOW = 0.3515625
const MAZE_SPEED_FAST = 0.703125

var maze_speed := 0.3515625
var maze_real_angle := 0.0
var maze_angle := 0.0
var rotation_dir := 1

var is_rotating = false
var rotation_type = 0

var rings_collected := 0
var barrier_active := false

const mus_main = preload("res://SONIC1/audio/music/Main.ogg")

const screen_result = "res://SONIC1/s1_results.tscn"

var start_wait := 15
var level_exit = false
var goal := false

var continue_collected := false

var fast_add := 0


func _ready():
	rotation_type = 0
	rotation_dir = -1
	AudioBus.emit_signal("audio_send", "Music", mus_main)
	Global.emit_signal("transition", "FadeInWhite")


func _process(delta):
	if start_wait > 0:
		start_wait -= 1
	elif !level_exit:
			is_rotating = true
			PlayerOBJ.enabled = true

	if level_exit == false:
		if rings_collected == 50 and continue_collected == false:
			continue_collected = true
			AudioBus.emit_signal("audio_send", "Jingle", AudioBus.ContinueJingle)

	if Emerald == null:
		if !level_exit:
			level_exit = true
			set_emerald()
			Global.end_ring_amount = rings_collected
			AudioServer.set_bus_mute(4, true)
			await get_tree().create_timer(0.2).timeout
			AudioBus.emit_signal("audio_send", "SFX_Extra", AudioBus.Exit)
			rotation_type = 1
			PlayerOBJ.enabled = false
			await get_tree().create_timer(0.5).timeout
			Global.emit_signal("transition", "FadeOutWhiteLong")
			await get_tree().create_timer(2.0).timeout
			AudioServer.set_bus_mute(4, false)
			Global.scene_manager.change_scene(screen_result, true, false)

	if goal == true:
		if !level_exit:
			level_exit = true
			Global.end_ring_amount = rings_collected
			AudioServer.set_bus_mute(4, true)
			AudioBus.emit_signal("audio_send", "SFX_Extra", AudioBus.Exit)
			rotation_type = 1
			PlayerOBJ.enabled = false
			await get_tree().create_timer(0.5).timeout
			Global.emit_signal("transition", "FadeOutWhiteLong")
			await get_tree().create_timer(2.0).timeout
			AudioServer.set_bus_mute(4, false)
			Global.scene_manager.change_scene(screen_result, true, false)


func _physics_process(delta):
	if rotation_type == 0:
		normal_rotation()
	elif rotation_type == 1:
		exit_rotation()

## Determines if you want smooth or sharp rotation
	maze_angle = round(maze_real_angle / ROTATION_AMOUNT) * ROTATION_AMOUNT
#	maze_angle = maze_real_angle

	PlayerOBJ.rotation = maze_angle

#	maze_angle = PlayerOBJ.rotation


func normal_rotation():
	if is_rotating == true:
		maze_real_angle += deg_to_rad(maze_speed) * rotation_dir
		maze_real_angle = fmod(maze_real_angle, 2*PI)


func exit_rotation():
	fast_add += 1
	if is_rotating == true:
		maze_real_angle += deg_to_rad(maze_speed) * rotation_dir * fast_add
#		maze_real_angle = fmod(maze_real_angle, 2*PI)


func set_emerald():
	Global.get_emerald = true
	if self.name == "S1_Stg1":
		Global.S1_Emerald[0] = 1
	if self.name == "S1_Stg2":
		Global.S1_Emerald[1] = 1
	if self.name == "S1_Stg3":
		Global.S1_Emerald[2] = 1
	if self.name == "S1_Stg4":
		Global.S1_Emerald[3] = 1
	if self.name == "S1_Stg5":
		Global.S1_Emerald[4] = 1
	if self.name == "S1_Stg6":
		Global.S1_Emerald[5] = 1
