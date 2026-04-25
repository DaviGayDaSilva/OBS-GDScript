extends "res://scripts/modules/base_module.gd"
class_name EncoderPipeline

var video_encoder := ""
var audio_encoder := ""
var rate_control: Dictionary = {}

func set_video_encoder(name: String) -> void:
	video_encoder = name

func set_audio_encoder(name: String) -> void:
	audio_encoder = name

func set_rate_control(config: Dictionary) -> void:
	rate_control = config
