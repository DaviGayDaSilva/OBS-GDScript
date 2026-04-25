extends "res://scripts/modules/base_module.gd"
class_name ProfileManager

var current_profile := "Padrão Leve"
var current_collection := "Cenas Principais"

func switch_profile(name: String) -> void:
	current_profile = name
