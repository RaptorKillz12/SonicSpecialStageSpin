extends Node

@onready var Anim = $TransAnim

var can_transition = true


func _ready():
	Global.connect("transition", fade)


func fade(type):
	if can_transition:
		match type:
			"FadeOutBlack":
				Anim.play("FadeOut_Blue")
			"FadeOutWhite":
				Anim.play("FadeOut_White")
			"FadeInBlack":
				Anim.play("FadeIn_Blue")
			"FadeInWhite":
				Anim.play("FadeIn_White")
			"FadeOutWhite2Black":
				Anim.play("FadeOut_White(IntoBlue)")
			"FadeOutWhiteLong":
				Anim.play("FadeOut_White(Long)")
		can_transition = false
		await get_tree().create_timer(0.333).timeout
		can_transition = true
