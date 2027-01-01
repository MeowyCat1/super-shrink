extends Area2D

class_name SpawnArea

@export var level := 1
@export var camera_zoom := 1.0
@export var max_size : Vector2 = Vector2(10, 10)

signal entered(leveltojump : SpawnArea)

func detect_player(body : Node2D):
	if body is Player:
		print("Entered via detect_player")
		emit_signal("entered", self)
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Loaded spawn area {0}".format([level]))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
