extends Node2D

var is_left = false


func _on_exit_area_body_entered(body):
	is_left = false


func _on_enter_area_body_exited(body):
	if is_left:
		get_parent().get_parent().barrier_active = true
		queue_free()


func _on_exit_area_body_exited(body):
	is_left = true
