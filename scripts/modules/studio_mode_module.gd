extends "res://scripts/modules/base_module.gd"
class_name StudioModeModule

var enabled_preview := false

func set_preview_mode(value: bool) -> void:
	enabled_preview = value
