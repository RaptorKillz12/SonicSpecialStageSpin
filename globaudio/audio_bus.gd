extends Node

var Mus_Muted := false
var SFX_Muted := false
var is_fade := false

var JumpSFX = preload("res://globaudio/SoundEffects/Jump.wav")
var RingR_SFX = preload("res://globaudio/SoundEffects/Ring (Right).wav")
var RingL_SFX = preload("res://globaudio/SoundEffects/Ring (Left).wav")
var BumperSFX = preload("res://globaudio/SoundEffects/Bumper.wav")
var Teleport = preload("res://globaudio/SoundEffects/Enter Stage.wav")
var Exit = preload("res://globaudio/SoundEffects/Exit Stage.wav")
var Beep = preload("res://globaudio/SoundEffects/Beep.wav")
var Error = preload("res://globaudio/SoundEffects/Error.wav")
var TallyEnd = preload("res://globaudio/SoundEffects/Score Tally.wav")

var EmeraldJingle = preload("res://globaudio/Jingles/ChaosEmerald.wav")
var ContinueJingle = preload("res://globaudio/Jingles/Continue Jingle.wav")

var ActClearS1_2 = preload("res://globaudio/Music/Act Clear (S1-S2).ogg")
var TestMusic = preload("res://globaudio/Music/TestMus.ogg")

signal audio_send(channel, sound2play)
signal music_stop
