extends Node2D

@onready var Sprite = $RingsSPR
@onready var Anim = $RingsSPR/RingsAnim
@onready var Collision = $RingsBody


func _ready():
	pass


func _process(delta):
	var ang = get_parent().get_parent().maze_angle
	Sprite.rotation = ang

	if Anim.current_animation == "Collected":
		await get_tree().create_timer(0.5333).timeout
		queue_free()


func _on_rings_body_body_entered(body):
	if body is Player:
		Collision.set_deferred("monitoring", false)
		get_parent().get_parent().rings_collected += 1
		Anim.play("Collected")
		if get_parent().get_parent().rings_collected % 2 == 0:
			AudioBus.emit_signal("audio_send", "SFX_2", AudioBus.RingR_SFX)
		else:
			AudioBus.emit_signal("audio_send", "SFX_1", AudioBus.RingL_SFX)
