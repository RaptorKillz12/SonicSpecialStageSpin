extends ParallaxBackground

@onready var Cloud0 = $Clouds_0
@onready var Cloud1 = $Clouds_1
@onready var Cloud2 = $Clouds_2
@onready var Cloud3 = $Clouds_3
@onready var Cloud4 = $Clouds_4
@onready var Cloud5 = $Clouds_5

@onready var Bubble0 = $Bubbles_0
@onready var Bubble1 = $Bubbles_1
@onready var Bubble2 = $Bubbles_2
@onready var Bubble3 = $Bubbles_3
@onready var Bubble4 = $Bubbles_4
@onready var Bubble5 = $Bubbles_5
@onready var Bubble6 = $Bubbles_6
@onready var Bubble7 = $Bubbles_7
@onready var Bubble8 = $Bubbles_8

## 0: no movement, 1: clouds, 2: bubbles
@export var mode := 0


func _ready():
	pass


func _process(delta):
	if mode == 1:
		Cloud0.motion_offset.x -= 1.5
		Cloud1.motion_offset.x -= 1.375
		Cloud2.motion_offset.x -= 1.25
		Cloud3.motion_offset.x -= 1.125
		Cloud4.motion_offset.x -= 1.0
		Cloud5.motion_offset.x -= 0.875
	if mode == 2:
		Bubble0.motion_offset.y -= 1
		Bubble0.motion_offset.x = sin(Engine.get_frames_drawn()/20.0) * (7)
		Bubble1.motion_offset.y -= 1
		Bubble1.motion_offset.x = sin((Engine.get_frames_drawn()+32)/30.0) * (-2)
		Bubble2.motion_offset.y -= 1
		Bubble2.motion_offset.x = sin(Engine.get_frames_drawn()/30.0) * (1)
		Bubble3.motion_offset.y -= 1
		Bubble3.motion_offset.x = sin((Engine.get_frames_drawn()-32)/20.0) * (-4)
		Bubble4.motion_offset.y -= 1
		Bubble4.motion_offset.x = sin((Engine.get_frames_drawn()-32)/30.0) * (3)
		Bubble5.motion_offset.y -= 1
		Bubble5.motion_offset.x = sin(Engine.get_frames_drawn()/20.0) * (-2)
		Bubble6.motion_offset.y -= 1
		Bubble6.motion_offset.x = sin((Engine.get_frames_drawn()-16)/15.0) * (8)
		Bubble7.motion_offset.y -= 1
		Bubble7.motion_offset.x = sin(Engine.get_frames_drawn()/20.0) * (-3)
		Bubble8.motion_offset.y -= 1
		Bubble8.motion_offset.x = sin((Engine.get_frames_drawn()+32)/20.0) * (1)
