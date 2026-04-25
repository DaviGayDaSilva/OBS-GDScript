extends Node
class_name App

const ModuleRegistry := preload("res://scripts/core/module_registry.gd")
const OBSFacade := preload("res://scripts/core/obs_facade.gd")

var registry := ModuleRegistry.new()
var obs := OBSFacade.new()

func boot() -> void:
	add_child(registry)
	add_child(obs)
	registry.register_defaults()
	obs.setup(registry)
	print("LightOBS iniciado com perfil leve.")
