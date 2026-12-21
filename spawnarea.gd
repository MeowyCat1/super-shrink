extends Area2D

class_name SpawnArea

@export var level := 1
@export var camera_zoom := 1.0

signal entered(level : int, camerazoom : float)

func detect_player(body : Node2D):
	if body is Player:
		emit_signal("entered", level, camera_zoom)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
