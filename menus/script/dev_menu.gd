extends Control

@onready var Quit_Option = $QuitLabel
@onready var Character_Option = $Character

@onready var MenuNode = $MainMenu
@onready var S1Node = $S1
@onready var S3Node = $S3

var is_able := false
var menu_type = "MAIN"
var menu_option := 0

const YELLOW_COLOR = Color("#FCFC00")
const WHITE_COLOR = Color("#FCFCFC")


func _ready():
#	Global.current_character = 0
	Global.emit_signal("transition", "FadeInBlack")
	await get_tree().create_timer(0.1).timeout
	AudioBus.emit_signal("audio_send", "Music", AudioBus.TestMusic)
	is_able = true
	menu_type = "MAIN"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if !is_able:
		return

	MenuNode.visible = false
	S1Node.visible = false
	S3Node.visible = false
	match menu_type:
		"MAIN":
			main_menu()
			MenuNode.visible = true
		"S1":
			S1_Menu()
			S1Node.visible = true
		"S3":
			S3_Menu()
			S3Node.visible = true

	if Input.is_action_just_pressed("Up"):
		menu_option -= 1
		AudioBus.emit_signal("audio_send", "SFX_5", AudioBus.Beep)
	elif Input.is_action_just_pressed("Down"):
		menu_option += 1
		AudioBus.emit_signal("audio_send", "SFX_5", AudioBus.Beep)

	if Input.is_action_just_pressed("Extra"):
		AudioBus.emit_signal("audio_send", "SFX_5", AudioBus.Beep)
		Global.current_character += 1
	if Global.current_character > 3:
		Global.current_character = 0
	Character_Option.text = str(Global.current_character).pad_zeros(2)

	## Change Filter
	if Input.is_action_just_pressed("Back"):
		if Global.current_filter == 0:
			Global.current_filter = 1
			Global.scene_manager.add_filter("res://filters/CRT.tscn")
			return
		if Global.current_filter == 1:
			Global.current_filter = 0
			Global.scene_manager.add_filter("res://filters/no_filter.tscn")
			return


func main_menu():
	Quit_Option.add_theme_color_override("default_color", WHITE_COLOR)
	$MainMenu/Sonic1Label.add_theme_color_override("default_color", WHITE_COLOR)
	$MainMenu/Sonic2Label.add_theme_color_override("default_color", WHITE_COLOR)
	$MainMenu/Sonic3Label.add_theme_color_override("default_color", WHITE_COLOR)
	$MainMenu/SonicCDLabel.add_theme_color_override("default_color", WHITE_COLOR)
	match menu_option:
		0:
			Quit_Option.add_theme_color_override("default_color", YELLOW_COLOR)
		1:
			$MainMenu/Sonic1Label.add_theme_color_override("default_color", YELLOW_COLOR)
		2:
			$MainMenu/Sonic2Label.add_theme_color_override("default_color", YELLOW_COLOR)
		3:
			$MainMenu/SonicCDLabel.add_theme_color_override("default_color", YELLOW_COLOR)
		4:
			$MainMenu/Sonic3Label.add_theme_color_override("default_color", YELLOW_COLOR)

	if Input.is_action_just_pressed("Enter"):
		match menu_option:
			0:
				get_tree().quit()
			1:
				menu_type = "S1"
				AudioBus.emit_signal("audio_send", "SFX_5", AudioBus.Beep)
				menu_option = 1
			2:
				is_able = false
				Global.emit_signal("transition", "FadeOutWhite")
				AudioBus.emit_signal("audio_send", "SFX_1", AudioBus.Teleport)
				AudioBus.is_fade = true
				await get_tree().create_timer(1.5).timeout
				Global.scene_manager.change_scene("res://SONIC2/levels/01.tscn", true, false, 1.25)
			3:
				AudioBus.emit_signal("audio_send", "SFX_1", AudioBus.Error)
			4:
				menu_type = "S3"
				AudioBus.emit_signal("audio_send", "SFX_5", AudioBus.Beep)
				menu_option = 1

	if menu_option < 0: menu_option = 4
	if menu_option > 4: menu_option = 0


func S1_Menu():
	Quit_Option.add_theme_color_override("default_color", WHITE_COLOR)
	$S1/Stage1Label.add_theme_color_override("default_color", WHITE_COLOR)
	$S1/Stage2Label.add_theme_color_override("default_color", WHITE_COLOR)
	$S1/Stage3Label.add_theme_color_override("default_color", WHITE_COLOR)
	$S1/Stage4Label.add_theme_color_override("default_color", WHITE_COLOR)
	$S1/Stage5Label.add_theme_color_override("default_color", WHITE_COLOR)
	$S1/Stage6Label.add_theme_color_override("default_color", WHITE_COLOR)
	$S1/Stage7Label.add_theme_color_override("default_color", WHITE_COLOR)
	match menu_option:
		0:
			Quit_Option.add_theme_color_override("default_color", YELLOW_COLOR)
		1:
			$S1/Stage1Label.add_theme_color_override("default_color", YELLOW_COLOR)
		2:
			$S1/Stage2Label.add_theme_color_override("default_color", YELLOW_COLOR)
		3:
			$S1/Stage3Label.add_theme_color_override("default_color", YELLOW_COLOR)
		4:
			$S1/Stage4Label.add_theme_color_override("default_color", YELLOW_COLOR)
		5:
			$S1/Stage5Label.add_theme_color_override("default_color", YELLOW_COLOR)
		6:
			$S1/Stage6Label.add_theme_color_override("default_color", YELLOW_COLOR)
		7:
			$S1/Stage7Label.add_theme_color_override("default_color", YELLOW_COLOR)

	if Input.is_action_just_pressed("Enter"):
		match menu_option:
			0:
				menu_type = "MAIN"
				AudioBus.emit_signal("audio_send", "SFX_5", AudioBus.Beep)
			1:
				enter_level("res://SONIC1/levels/01.tscn")
			2:
				enter_level("res://SONIC1/levels/02.tscn")
			3:
				enter_level("res://SONIC1/levels/03.tscn")
			4:
				enter_level("res://SONIC1/levels/04.tscn")
			5:
				enter_level("res://SONIC1/levels/05.tscn")
			6:
				enter_level("res://SONIC1/levels/06.tscn")
			7:
				enter_level("res://SONIC1/levels/07.tscn")

	if menu_option < 0: menu_option = 7
	if menu_option > 7: menu_option = 0


func S3_Menu():
	Quit_Option.add_theme_color_override("default_color", WHITE_COLOR)
	$S3/SpecialLabel.add_theme_color_override("default_color", WHITE_COLOR)
	$S3/GumballLabel.add_theme_color_override("default_color", WHITE_COLOR)
	$S3/GlowingLabel.add_theme_color_override("default_color", WHITE_COLOR)
	$S3/SlotMachineLabel.add_theme_color_override("default_color", WHITE_COLOR)
	match menu_option:
		0:
			Quit_Option.add_theme_color_override("default_color", YELLOW_COLOR)
		1:
			$S3/SpecialLabel.add_theme_color_override("default_color", YELLOW_COLOR)
		2:
			$S3/GumballLabel.add_theme_color_override("default_color", YELLOW_COLOR)
		3:
			$S3/GlowingLabel.add_theme_color_override("default_color", YELLOW_COLOR)
		4:
			$S3/SlotMachineLabel.add_theme_color_override("default_color", YELLOW_COLOR)

	if Input.is_action_just_pressed("Enter"):
		match menu_option:
			0:
				menu_type = "MAIN"
				AudioBus.emit_signal("audio_send", "SFX_5", AudioBus.Beep)
			1:
				AudioBus.emit_signal("audio_send", "SFX_1", AudioBus.Error)
			2:
				AudioBus.emit_signal("audio_send", "SFX_1", AudioBus.Error)
			3:
				AudioBus.emit_signal("audio_send", "SFX_1", AudioBus.Error)
			4:
				AudioBus.emit_signal("audio_send", "SFX_1", AudioBus.Error)

	if menu_option < 0: menu_option = 4
	if menu_option > 4: menu_option = 0


func enter_level(newscene):
	is_able = false
	Global.emit_signal("transition", "FadeOutWhite")
	AudioBus.emit_signal("audio_send", "SFX_1", AudioBus.Teleport)
	AudioBus.is_fade = true
	await get_tree().create_timer(1.5).timeout
	Global.scene_manager.change_scene(newscene, true, false)
