class_name SceneManager extends Node

@onready var LoadedScene: Node2D = $ViewScaleContainer/ViewScale/LoadedScene
@onready var LoadedFilter: Node2D = $Filter

var current_scene
var current_filter


func _init() -> void:
	Global.scene_manager = self


func _ready() -> void:
	current_scene = $ViewScaleContainer/ViewScale/LoadedScene/DEVMenu
	current_filter = $Filter/NoFilter


## gen_res [1.0=320; 1.25=256]
func change_scene(new_scene: String, delete: bool = true, keep_running: bool = false, gen_res: float = 1.0) -> void:
	if current_scene != null:
		if delete:
			current_scene.queue_free()
		elif keep_running:
			current_scene.visable = false
		else:
			remove_child(current_scene)
	var new = load(new_scene).instantiate()
	$ViewScaleContainer.scale = Vector2(gen_res, 1)
	LoadedScene.add_child(new)
	current_scene = new


func add_filter(filter: String) -> void:
	if current_filter != null:
		current_filter.queue_free()
	var new_filt = load(filter).instantiate()
	LoadedFilter.add_child(new_filt)
	current_filter = new_filt
