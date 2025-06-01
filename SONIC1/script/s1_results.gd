extends Node2D

@onready var MainText := $Main/MainText
@onready var ScoreText := $ScoreText/ScoreNum
@onready var RingText := $RingBonusText/RingBonusNum

@onready var Continue := $ContinueText
@onready var ContinueIco := $ContinueText/ContinueIcon
@onready var ContinueAnim := $ContinueText/ContinueIcon/ContinueAnim
@onready var Emeralds := $Emeralds
@onready var MainAnim := $MainAnim

const SPECIAL = "SPECIAL STAGE"
const CHAOS_EM = "CHAOS EMERALDS"
const SONIC_GOT = "SONIC_GOT_THEM_ALL"
const TAILS_GOT = "TAILS_GOT_THEM_ALL"
const KNUX_GOT = "KNUX_GOT_THEM_ALL"

var ring_score := 0
var score := 0

var seventh:= false

var tallydown = false


func _ready():
	score = Global.score
	ring_score = Global.end_ring_amount * 100
	ContinueIco.visible = false
	if Global.S1_Emerald[6] == 1:
		seventh = true
	else:
		seventh = false

	if !check_if_comp():
		if Global.get_emerald == true:
			MainText.text = CHAOS_EM
		else:
			MainText.text = SPECIAL
	else:
		match Global.current_character:
			0:
				MainText.text = SONIC_GOT
			1:
				MainText.text = SONIC_GOT
			2:
				MainText.text = TAILS_GOT
			3:
				MainText.text = KNUX_GOT

	Global.emit_signal("transition", "FadeInWhite")

	Emeralds.get_node("Em01").visible = false
	Emeralds.get_node("Em02").visible = false
	Emeralds.get_node("Em03").visible = false
	Emeralds.get_node("Em04").visible = false
	Emeralds.get_node("Em05").visible = false
	Emeralds.get_node("Em06").visible = false
	Emeralds.get_node("Em07").visible = false
	if Global.S1_Emerald.get(0) == 1:
		Emeralds.get_node("Em01").visible = true
	if Global.S1_Emerald.get(1) == 1:
		Emeralds.get_node("Em02").visible = true
	if Global.S1_Emerald.get(2) == 1:
		Emeralds.get_node("Em03").visible = true
	if Global.S1_Emerald.get(3) == 1:
		Emeralds.get_node("Em04").visible = true
	if Global.S1_Emerald.get(4) == 1:
		Emeralds.get_node("Em05").visible = true
	if Global.S1_Emerald.get(5) == 1:
		Emeralds.get_node("Em06").visible = true
	if Global.S1_Emerald.get(6) == 1:
		Emeralds.get_node("Em07").visible = true

	Continue.visible = false
	if Global.end_ring_amount >= 50:
		Continue.visible = true

	if seventh == true:
		MainAnim.play("Enter7")
	else:
		MainAnim.play("Enter6")

	await get_tree().create_timer(0.2).timeout
	AudioBus.emit_signal("audio_send", "Music", AudioBus.ActClearS1_2)
	await get_tree().create_timer(4.1).timeout
	tallydown = true


func _process(delta):
	Global.get_emerald = false

	if tallydown:
		tally_score()

	RingText.text = str(ring_score)
	ScoreText.text = str(score)


func tally_score():
	var frame_count = Engine.get_frames_drawn()
	if ring_score > 0:
		if frame_count % 3 == 0:
			AudioBus.emit_signal("audio_send", "SFX_5", AudioBus.Beep)
		ring_score -= 100
		score += 100
	else:
		tallydown = false
		Global.score = score
		AudioBus.emit_signal("audio_send", "SFX_3", AudioBus.TallyEnd)
		if Global.end_ring_amount >= 50:
			Global.end_ring_amount = 0
			await get_tree().create_timer(1.5).timeout
			AudioBus.emit_signal("audio_send", "Jingle", AudioBus.ContinueJingle)
			match Global.current_character:
				0:
					ContinueAnim.play("Sonic")
				1:
					ContinueAnim.play("Sonic")
				2:
					ContinueAnim.play("Tails")
				3:
					ContinueAnim.play("Knux")
			await get_tree().create_timer(4.5).timeout
			Global.emit_signal("transition", "FadeOutWhite2Black")
			AudioBus.emit_signal("audio_send", "SFX_1", AudioBus.Teleport)
			await get_tree().create_timer(1.5).timeout
			Global.scene_manager.change_scene("res://menus/dev_menu.tscn", true, false)
		else:
			Global.end_ring_amount = 0
			await get_tree().create_timer(2.5).timeout
			Global.emit_signal("transition", "FadeOutWhite2Black")
			AudioBus.emit_signal("audio_send", "SFX_1", AudioBus.Teleport)
			await get_tree().create_timer(1.5).timeout
			Global.scene_manager.change_scene("res://menus/dev_menu.tscn", true, false)


func check_if_comp():
	if Global.S1_Emerald == [1, 1, 1, 1, 1, 1, 0]:
		return true
	elif Global.S1_Emerald == [1, 1, 1, 1, 1, 1, 1]:
		return true
