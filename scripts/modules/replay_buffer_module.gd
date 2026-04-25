extends "res://scripts/modules/base_module.gd"
class_name ReplayBufferModule

var seconds := 20

func configure(length_seconds: int) -> void:
	seconds = clamp(length_seconds, 5, 120)

func save_replay() -> void:
	print("Replay salvo (%ss)." % seconds)
