extends Node2D

@onready var Sprite = $BumperSPR
@onready var Anim = $BumperSPR/BumperAnim


func _ready():
	pass


func _process(delta):
	var ang = get_parent().get_parent().maze_angle
	Sprite.rotation = ang


func _on_bumper_area_body_entered(body):
	if body is Player:
		body.bumper_hit(self)
		Anim.play("Hit")
		AudioBus.emit_signal("audio_send", "SFX_3", AudioBus.BumperSFX)
