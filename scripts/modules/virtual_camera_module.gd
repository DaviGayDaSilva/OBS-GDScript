extends "res://scripts/modules/base_module.gd"
class_name VirtualCameraModule

var active := false

func toggle(value: bool) -> void:
	active = value
