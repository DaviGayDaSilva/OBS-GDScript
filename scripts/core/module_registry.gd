extends Node
class_name ModuleRegistry

const SceneComposer := preload("res://scripts/modules/scene_composer.gd")
const SourceHub := preload("res://scripts/modules/source_hub.gd")
const AudioMixer := preload("res://scripts/modules/audio_mixer.gd")
const EncoderPipeline := preload("res://scripts/modules/encoder_pipeline.gd")
const RecordingModule := preload("res://scripts/modules/recording_module.gd")
const StreamingModule := preload("res://scripts/modules/streaming_module.gd")
const ReplayBufferModule := preload("res://scripts/modules/replay_buffer_module.gd")
const VirtualCameraModule := preload("res://scripts/modules/virtual_camera_module.gd")
const StudioModeModule := preload("res://scripts/modules/studio_mode_module.gd")
const TransitionEngine := preload("res://scripts/modules/transition_engine.gd")
const OutputRouter := preload("res://scripts/modules/output_router.gd")
const StatsTelemetry := preload("res://scripts/modules/stats_telemetry.gd")
const PluginRuntime := preload("res://scripts/modules/plugin_runtime.gd")
const HotkeySystem := preload("res://scripts/modules/hotkey_system.gd")
const ProfileManager := preload("res://scripts/modules/profile_manager.gd")
const ServiceConnectors := preload("res://scripts/modules/service_connectors.gd")

var modules: Dictionary = {}

func register_defaults() -> void:
	_register("scene_composer", SceneComposer.new())
	_register("source_hub", SourceHub.new())
	_register("audio_mixer", AudioMixer.new())
	_register("encoder_pipeline", EncoderPipeline.new())
	_register("recording", RecordingModule.new())
	_register("streaming", StreamingModule.new())
	_register("replay_buffer", ReplayBufferModule.new())
	_register("virtual_camera", VirtualCameraModule.new())
	_register("studio_mode", StudioModeModule.new())
	_register("transition_engine", TransitionEngine.new())
	_register("output_router", OutputRouter.new())
	_register("stats", StatsTelemetry.new())
	_register("plugin_runtime", PluginRuntime.new())
	_register("hotkeys", HotkeySystem.new())
	_register("profiles", ProfileManager.new())
	_register("services", ServiceConnectors.new())

func get_module(id: String) -> Node:
	return modules.get(id)

func list_modules() -> PackedStringArray:
	return PackedStringArray(modules.keys())

func _register(id: String, module: Node) -> void:
	module.name = id
	modules[id] = module
	add_child(module)
