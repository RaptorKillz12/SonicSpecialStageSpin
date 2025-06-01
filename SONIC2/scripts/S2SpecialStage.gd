extends Node2D

@onready var Half_Pipe = $HalfPipe/HalfPipeAnim
@onready var BG_Anim = $BG/BGAnim

@export var SS_Progress := false
var SS_Loop := 0

var enabled = false

const mus_main = preload("res://SONIC2/audio/music/Main.ogg")


func _ready():
	Global.emit_signal("transition", "FadeInWhite")

	$HalfPipe.frame = 0

	await get_tree().create_timer(0.5).timeout
	AudioBus.emit_signal("audio_send", "Music", mus_main)
	enabled = true


func _process(delta):
	if !enabled:
		return

	if SS_Progress == true:
		SS_Loop += 1
		SS_Progress = false

	stage_01()

	match Half_Pipe.current_animation:
		"Straight":
			BG_Anim.play("Idle")
		"Straight2Curve_Right":
			BG_Anim.play("Right")
		"Straight2Curve_Left":
			BG_Anim.play("Left")
		"Downward_Left":
			if BG_Anim.current_animation != "Left" and BG_Anim.current_animation != "Right":
				BG_Anim.play("DownLeft")
		"Downward_Right":
			if BG_Anim.current_animation != "Left" and BG_Anim.current_animation != "Right":
				BG_Anim.play("DownRight")
		"Downward_Left2Right":
			if BG_Anim.current_animation != "Left" and BG_Anim.current_animation != "Right":
				BG_Anim.play("DownRight")
		"Downward_Right2Left":
			if BG_Anim.current_animation != "Left" and BG_Anim.current_animation != "Right":
				BG_Anim.play("DownLeft")
		"Upward_Left":
			if BG_Anim.current_animation != "Left" and BG_Anim.current_animation != "Right":
				BG_Anim.play("UpLeft")
		"Upward_Right":
			if BG_Anim.current_animation != "Left" and BG_Anim.current_animation != "Right":
				BG_Anim.play("UpRight")
		"Upward_Left2Right":
			if BG_Anim.current_animation != "Left" and BG_Anim.current_animation != "Right":
				BG_Anim.play("UpRight")
		"Upward_Right2Left":
			if BG_Anim.current_animation != "Left" and BG_Anim.current_animation != "Right":
				BG_Anim.play("UpLeft")

	if Input.is_action_just_pressed("Enter"):
		Global.emit_signal("transition", "FadeOutWhite2Black")
		AudioBus.is_fade = true
		AudioBus.emit_signal("audio_send", "SFX_1", AudioBus.Teleport)
		await get_tree().create_timer(1.5).timeout
		Global.scene_manager.change_scene("res://menus/dev_menu.tscn", true, false, 1.0)


func stage_01():
	match SS_Loop:
		0:
			Half_Pipe.play("Straight")
		14:
			Half_Pipe.play("Straight2Curve_Right")
		15:
			Half_Pipe.play("Curve_Right")
		16:
			Half_Pipe.play("Curve2Straight_Right")
		17:
			Half_Pipe.play("Straight")
		25:
			Half_Pipe.play("Straight2Curve_Right")
		26:
			Half_Pipe.play("Curve_Right")
		27:
			Half_Pipe.play("Curve2Straight_Right")
		28:
			Half_Pipe.play("Straight")
		46:
			Half_Pipe.play("Straight2Curve_Right")
		47:
			Half_Pipe.play("Curve_Right")
		48:
			Half_Pipe.play("Upward_Right")
		49:
			Half_Pipe.play("Curve_Right")
		50:
			Half_Pipe.play("Curve2Straight_Right")
		51:
			Half_Pipe.play("Straight")
		61:
			Half_Pipe.play("Straight2Curve_Right")
		62:
			Half_Pipe.play("Curve_Right")
		63:
			Half_Pipe.play("Downward_Right2Left")
		64:
			Half_Pipe.play("Curve_Left")
		65:
			Half_Pipe.play("Curve2Straight_Left")
		66:
			Half_Pipe.play("Straight")
		76:
			Half_Pipe.play("Straight2Curve_Right")
		77:
			Half_Pipe.play("Curve_Right")
		78:
			Half_Pipe.play("Curve2Straight_Right")
		79:
			Half_Pipe.play("Straight")
		85:
			Half_Pipe.play("Straight2Curve_Right")
		86:
			Half_Pipe.play("Curve_Right")
		87:
			Half_Pipe.play("Curve2Straight_Right")
		88:
			Half_Pipe.play("Straight")
		94:
			Half_Pipe.play("Straight2Curve_Left")
		95:
			Half_Pipe.play("Curve_Left")
		96:
			Half_Pipe.play("Curve2Straight_Left")
		97:
			Half_Pipe.play("Straight")
		103:
			Half_Pipe.play("Straight2Curve_Right")
		104:
			Half_Pipe.play("Curve_Right")
		105:
			Half_Pipe.play("Curve2Straight_Right")
		106:
			Half_Pipe.play("Straight")
		112:
			Half_Pipe.play("Straight2Curve_Left")
		113:
			Half_Pipe.play("Curve_Left")
		114:
			Half_Pipe.play("Curve2Straight_Left")
		115:
			Half_Pipe.play("Straight")
