extends "res://scripts/modules/base_module.gd"
class_name StatsTelemetry

func sample() -> Dictionary:
	return {
		"cpu_percent": 10.0,
		"render_lag_frames": 0,
		"dropped_frames": 0,
		"memory_mb": 220
	}
