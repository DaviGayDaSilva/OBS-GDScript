extends "res://scripts/modules/base_module.gd"
class_name AudioMixer

var tracks: Dictionary = {}

func add_track(track_name: String) -> void:
	tracks[track_name] = {"filters": [], "volume_db": 0.0, "monitor": false}

func add_filter(track_name: String, filter_name: String) -> void:
	if tracks.has(track_name):
		tracks[track_name]["filters"].append(filter_name)
