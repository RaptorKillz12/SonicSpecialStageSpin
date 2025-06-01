extends Node

## FM
@onready var SFX_1 = $"SFX 1"
@onready var SFX_2 = $"SFX 2"
@onready var SFX_3 = $"SFX 3"

## PSG
@onready var SFX_4 = $"SFX 4"
@onready var SFX_5 = $"SFX 5"

## Music & Extras
@onready var Music = $Music
@onready var Jingle = $Jingle
@onready var SFX_Extra = $"SFX Extra"

@export var Mus_Volume := 0.0


func _ready():
	AudioBus.connect("audio_send", play_sound)
	AudioBus.connect("music_stop", stop_music)


func _process(delta):
	if AudioBus.SFX_Muted:
		AudioServer.set_bus_mute(2, true)
	else:
		AudioServer.set_bus_mute(2, false)
	if AudioBus.Mus_Muted:
		AudioServer.set_bus_mute(1, true)
	else:
		AudioServer.set_bus_mute(1, false)

	if AudioBus.is_fade:
		fade_music_vol()


func play_sound(chanNum, audioSent):
	if chanNum == "SFX_1":
		SFX_1.stream = audioSent
		SFX_1.play()
	elif chanNum == "SFX_2":
		SFX_2.stream = audioSent
		SFX_2.play()
	elif chanNum == "SFX_3":
		SFX_3.stream = audioSent
		SFX_3.play()
		SFX_1.stop()
		SFX_2.stop()
	elif chanNum == "SFX_4":
		SFX_4.stream = audioSent
		SFX_4.play()
	elif chanNum == "SFX_5":
		SFX_5.stream = audioSent
		SFX_5.play()
	elif chanNum == "Music":
		Music.stream = audioSent
		Music.play()
	elif chanNum == "Jingle":
		Jingle.stream = audioSent
		Jingle.play()
	elif chanNum == "SFX_Extra":
		SFX_Extra.stream = audioSent
		SFX_Extra.play()
	return


func stop_music():
	Music.stop()


func fade_music_vol():
	Mus_Volume -= 0.5
	if Mus_Volume < -30.0:
		stop_music()
		AudioBus.is_fade = false
		await get_tree().create_timer(0.1).timeout
		Mus_Volume = 0
	AudioServer.set_bus_volume_db(1, Mus_Volume)
