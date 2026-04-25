extends "res://scripts/modules/base_module.gd"
class_name SourceHub

var sources: Dictionary = {}

func register_source(source_type: String, config: Dictionary) -> void:
	sources[source_type] = {
		"config": config,
		"active": true,
		"async_tick_ms": 33
	}

func enable_source(source_type: String, value: bool) -> void:
	if sources.has(source_type):
		sources[source_type]["active"] = value
