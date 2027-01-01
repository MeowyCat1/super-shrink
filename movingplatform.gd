extends AnimatableBody2D

@export var duration : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Start Loading Platform")
	var tween := create_tween()
	tween.tween_property(self, "global_position", $Start.global_position, duration)
	tween.tween_property(self, "global_position", $Finish.global_position, duration)
	tween.set_loops()
	tween.play()
	print("Finished Loading Platform")
