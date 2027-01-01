extends Node2D

class_name Game

@export var current_level : SpawnArea

@onready var player : Player = $Player

@onready var cam : Camera2D = $Player/Camera2D

var spawnareas : Array[SpawnArea]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Registering Spawns")
	spawnareas = [$SpawnArea0, $SpawnArea1, $SpawnArea2, $SpawnArea3, $SpawnArea4, $SpawnArea5]
	print("Finished Registering Spawns")
	print("Initialising debug console")
	#var console_thread := Thread.new()
	#console_thread.start(debug_console.bind(spawnareas))
	
	
func debug_console(areas : Array[SpawnArea]) -> void:
	while true:
		print("Enter a level to jump to:")
		var jumpto := OS.read_string_from_stdin()
		
		if jumpto.is_valid_int():
			var index := jumpto.to_int()
			if index >= 0 and index <= areas.size() - 1:
				jump_to_level.call_deferred(areas[index])
			else:
				print("Couldn't jump to level: not a valid level number entered.")
		else:
			print("Couldn't jump to level: not a valid integer entered.")



func jump_to_level(leveltojump: SpawnArea):
	print("Entered: {0}".format([leveltojump.level]))
	current_level = leveltojump
	var tween = get_tree().create_tween()
	tween.tween_property(cam, "zoom", Vector2(leveltojump.camera_zoom, leveltojump.camera_zoom), 1)
	tween.play()
	
func kill_player() -> void:
	player.position = current_level.position
	
func fell_out_of_world(body : Node2D) -> void:
	if body is Player:
		kill_player()
