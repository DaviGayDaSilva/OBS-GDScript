extends "res://scripts/modules/base_module.gd"
class_name PluginRuntime

var loaded_plugins: PackedStringArray = []

func load_plugin(name: String) -> void:
	loaded_plugins.append(name)
