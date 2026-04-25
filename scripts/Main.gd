extends Node

const App := preload("res://scripts/core/app.gd")

var app: App

func _ready() -> void:
	app = App.new()
	add_child(app)
	app.boot()
