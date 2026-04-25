extends "res://scripts/modules/base_module.gd"
class_name RecordingModule

var recording := false

func start_recording(path: String) -> void:
	recording = true
	print("Gravação iniciada em: %s" % path)

func stop_recording() -> void:
	recording = false
