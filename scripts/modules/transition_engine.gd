extends "res://scripts/modules/base_module.gd"
class_name TransitionEngine

var current_transition := "fade"
var duration_ms := 250

func set_transition(name: String, ms: int) -> void:
	current_transition = name
	duration_ms = max(ms, 50)
