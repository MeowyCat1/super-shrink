extends Node2D

@export var current_level = 0

@onready var player : Player = $Player

@onready var cam : Camera2D = $Player/Camera2D

var spawnareas : Array[SpawnArea]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawnareas = [$SpawnArea0, $SpawnArea1, $SpawnArea2, $SpawnArea3]


# Called every frame. 'delta' is the elapsed time since the previous frame.

func handle_enter_spawn_area(level: int, camerazoom : float) -> void:
	print("Entered: {0}".format([level]))
	current_level = level
	var tween = get_tree().create_tween()
	tween.tween_property(cam, "zoom", Vector2(camerazoom, camerazoom), 1)
	tween.play()
	
func kill_player() -> void:
	player.position = spawnareas[current_level].position
	
func fell_out_of_world(body : Node2D) -> void:
	if body is Player:
		kill_player()
