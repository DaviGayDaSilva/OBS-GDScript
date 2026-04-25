extends "res://scripts/modules/base_module.gd"
class_name HotkeySystem

var bindings: Dictionary = {
	"start_stream": "Ctrl+Shift+S",
	"stop_stream": "Ctrl+Shift+E",
	"start_record": "Ctrl+Shift+R",
	"save_replay": "Ctrl+Shift+B"
}
