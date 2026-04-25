extends Node
class_name OBSFacade

var registry: ModuleRegistry

func setup(p_registry: ModuleRegistry) -> void:
	registry = p_registry
	_configure_sources()
	_configure_audio()
	_configure_output()

func _configure_sources() -> void:
	var source_hub = registry.get_module("source_hub")
	source_hub.register_source("display_capture", {"fps": 60, "quality": "balanced"})
	source_hub.register_source("window_capture", {"fps": 60, "quality": "balanced"})
	source_hub.register_source("video_capture", {"resolution": "1920x1080"})
	source_hub.register_source("image", {})
	source_hub.register_source("browser", {"gpu_accel": false})
	source_hub.register_source("text", {})
	source_hub.register_source("media", {"hardware_decode": true})
	source_hub.register_source("color", {})

func _configure_audio() -> void:
	var mixer = registry.get_module("audio_mixer")
	mixer.add_track("desktop")
	mixer.add_track("mic")
	mixer.add_filter("mic", "noise_suppression")
	mixer.add_filter("mic", "compressor")
	mixer.add_filter("desktop", "limiter")

func _configure_output() -> void:
	var encoder = registry.get_module("encoder_pipeline")
	encoder.set_video_encoder("h264_light")
	encoder.set_audio_encoder("aac")
	encoder.set_rate_control({"mode": "CBR", "bitrate_kbps": 4500})
