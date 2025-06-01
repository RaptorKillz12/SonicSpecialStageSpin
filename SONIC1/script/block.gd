extends Node2D

@onready var Sprite = $BlockSPR

@export var Block_Color = 0

var frame_block_color := 0

var timer_01 := 0
var timer_02 := 1

var block_color_add := 0


func _ready():
	match Block_Color:
		0:
			block_color_add = 0
		1:
			block_color_add = 16
		2:
			block_color_add = 32
		3:
			block_color_add = 48


func _process(delta):
	match Block_Color:
		0:
			block_color_add = 0
			if frame_block_color == 1 && timer_02 == 1:
				block_color_add = 16
			if frame_block_color == 2 && timer_02 == 2:
				block_color_add = 16
			if frame_block_color == 3 && timer_02 == 3:
				block_color_add = 16
			if frame_block_color == 4 && timer_02 == 4:
				block_color_add = 16
			if frame_block_color == 5 && timer_02 == 5:
				block_color_add = 16
			if frame_block_color == 6 && timer_02 == 6:
				block_color_add = 16
			if frame_block_color == 7 && timer_02 == 7:
				block_color_add = 16
			if frame_block_color == 8 && timer_02 == 8:
				block_color_add = 16
		1:
			block_color_add = 16
			if frame_block_color == 1 && timer_02 == 1:
				block_color_add = 48
			if frame_block_color == 2 && timer_02 == 2:
				block_color_add = 48
			if frame_block_color == 3 && timer_02 == 3:
				block_color_add = 48
			if frame_block_color == 4 && timer_02 == 4:
				block_color_add = 48
			if frame_block_color == 5 && timer_02 == 5:
				block_color_add = 48
			if frame_block_color == 6 && timer_02 == 6:
				block_color_add = 48
			if frame_block_color == 7 && timer_02 == 7:
				block_color_add = 48
			if frame_block_color == 8 && timer_02 == 8:
				block_color_add = 48
		2:
			block_color_add = 32
			if frame_block_color == 1 && timer_02 == 1:
				block_color_add = 0
			if frame_block_color == 2 && timer_02 == 2:
				block_color_add = 0
			if frame_block_color == 3 && timer_02 == 3:
				block_color_add = 0
			if frame_block_color == 4 && timer_02 == 4:
				block_color_add = 0
			if frame_block_color == 5 && timer_02 == 5:
				block_color_add = 0
			if frame_block_color == 6 && timer_02 == 6:
				block_color_add = 0
			if frame_block_color == 7 && timer_02 == 7:
				block_color_add = 0
			if frame_block_color == 8 && timer_02 == 8:
				block_color_add = 0
		3:
			block_color_add = 48
			if frame_block_color == 1 && timer_02 == 1:
				block_color_add = 32
			if frame_block_color == 2 && timer_02 == 2:
				block_color_add = 32
			if frame_block_color == 3 && timer_02 == 3:
				block_color_add = 32
			if frame_block_color == 4 && timer_02 == 4:
				block_color_add = 32
			if frame_block_color == 5 && timer_02 == 5:
				block_color_add = 32
			if frame_block_color == 6 && timer_02 == 6:
				block_color_add = 32
			if frame_block_color == 7 && timer_02 == 7:
				block_color_add = 32
			if frame_block_color == 8 && timer_02 == 8:
				block_color_add = 32

	timer_01 += 1
	if timer_01 > 7:
		timer_01 = 0
		timer_02 += 1

	if timer_02 > 8:
		timer_02 = 1


func _physics_process(delta):
	var ang = get_parent().get_parent().get_parent().get_parent().maze_angle
#	var rot_dir = get_parent().get_parent().rotation_dir
	Sprite.rotation = ang
#	if rot_dir == -1:
#		Sprite.frame = abs(int(rad_to_deg(ang)/5.625 -64) % 16)
#	elif rot_dir == 1:
#		Sprite.frame = abs(int(rad_to_deg(ang)/5.625 -64) % 16)
	Sprite.frame = abs(int(rad_to_deg(ang)/5.625 -64) % 16) + block_color_add
