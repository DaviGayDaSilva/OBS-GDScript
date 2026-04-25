extends "res://scripts/modules/base_module.gd"
class_name OutputRouter

var outputs := ["preview", "stream", "recording", "virtual_camera"]

func route(frame: Variant) -> void:
	_ = frame
