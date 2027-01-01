extends CharacterBody2D

class_name Player

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

const GROW_RATIO : float = 0.1

@onready var sprite : AnimatedSprite2D = $AnimatedSprite2D

@onready var cast : ShapeCast2D = $ShapeCast2D

func _ready() -> void:
	print("Loaded Player")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	self.rotation_degrees = 0
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY * (scale.x/4 + 1)
		
	
	if Input.is_action_pressed("grow") && !cast.is_colliding():
		self.scale += Vector2(GROW_RATIO, GROW_RATIO)
	if Input.is_action_pressed("shrink"):
		self.scale -= Vector2(GROW_RATIO, GROW_RATIO)


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		sprite.play("running")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		sprite.play("idle")
	move_and_slide()
