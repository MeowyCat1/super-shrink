extends AudioStreamPlayer2D

class_name MusicPlayer

@export var audiopath : String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var file := FileAccess.open(audiopath, FileAccess.READ)
	var sound := AudioStreamMP3.new()
	sound.data = file.get_buffer(file.get_length())
	sound.loop = true
	self.stream = sound
	self.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
