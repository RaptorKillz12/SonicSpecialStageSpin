extends Node3D

@onready var ScrollingSky := $BGSky
@onready var ScrollingBirds := $Birds


func _ready():
	$Birds/BirdModel.get_node("AnimationPlayer").play("BirdArmAction")
	$Birds/BirdModel2.get_node("AnimationPlayer").play("BirdArmAction")
	$Birds/BirdModel3.get_node("AnimationPlayer").play("BirdArmAction")
	$Birds/BirdModel4.get_node("AnimationPlayer").play("BirdArmAction")
	$Birds/BirdModel5.get_node("AnimationPlayer").play("BirdArmAction")
	$Birds/BirdModel6.get_node("AnimationPlayer").play("BirdArmAction")
	$Birds/BirdModel7.get_node("AnimationPlayer").play("BirdArmAction")
	$Birds/BirdModel8.get_node("AnimationPlayer").play("BirdArmAction")
	$Birds/BirdModel9.get_node("AnimationPlayer").play("BirdArmAction")


func _process(delta):
	ScrollingSky.position.x -= 0.1
	if ScrollingSky.position.x <= -19:
		ScrollingSky.position.x = 45

	ScrollingBirds.position.x += 0.06
	if ScrollingBirds.position.x >= 4:
		ScrollingBirds.position.x = -4
	ScrollingBirds.position.y += 0.01
	if ScrollingBirds.position.y >= 4:
		ScrollingBirds.position.y = -4
