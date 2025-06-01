extends Node2D

@onready var EmeraldSprite = $EmeraldsSPR
@onready var EmeraldAnim = $EmeraldsSPR/EmeraldsAnim
@onready var Collision = $EmeraldsBody
@onready var SparkSprite = $SparkleSPR
@onready var SparkAnim = $SparkleSPR/SparkleAnim

@export var Emerald_Color := 0


func _ready():
	match Emerald_Color:
		0:
			EmeraldAnim.play("Blue")
		1:
			EmeraldAnim.play("Yellow")
		2:
			EmeraldAnim.play("Pink")
		3:
			EmeraldAnim.play("Green")
		4:
			EmeraldAnim.play("Red")
		5:
			EmeraldAnim.play("White")
		6:
			EmeraldAnim.play("Cyan")


func _process(delta):
	var ang = get_parent().maze_angle
	EmeraldSprite.rotation = ang
	SparkSprite.rotation = ang

#	if Anim.current_animation == "Collected":


func _on_emeralds_body_body_entered(body):
	if body is Player:
		Collision.set_deferred("monitoring", false)
		EmeraldSprite.visible = false
		SparkAnim.play("Collected")
		body.diamond_timer = -1
		AudioBus.emit_signal("music_stop")
		AudioBus.emit_signal("audio_send", "Jingle", AudioBus.EmeraldJingle)
		await get_tree().create_timer(0.5333).timeout
		queue_free()
