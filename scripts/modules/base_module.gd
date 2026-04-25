extends Node
class_name BaseModule

var enabled := true

func lightweight_config() -> Dictionary:
	return {"low_latency": true, "reduced_memory": true}
