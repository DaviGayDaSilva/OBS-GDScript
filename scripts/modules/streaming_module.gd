extends "res://scripts/modules/base_module.gd"
class_name StreamingModule

var live := false

func start_stream(service: String, key: String) -> void:
	live = true
	print("Live iniciada em %s (key mascarada)." % service)

func stop_stream() -> void:
	live = false
