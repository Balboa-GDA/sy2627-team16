extends CharacterBody2D

##how fast bonita walks in pixels per second
@export var speed = 300.0

## how strong her jump is, more negative is higher
@export var jump_velocity = -400.0

## How fast she falls. Higher gravity = falls faster and jumps lower.
@export var gravity = 980.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()
