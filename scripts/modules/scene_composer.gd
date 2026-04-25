extends "res://scripts/modules/base_module.gd"
class_name SceneComposer

var scenes: Dictionary = {}

func create_scene(scene_name: String) -> void:
	scenes[scene_name] = {"items": [], "filters": []}

func add_item(scene_name: String, source_id: String) -> void:
	if not scenes.has(scene_name):
		create_scene(scene_name)
	scenes[scene_name]["items"].append(source_id)
