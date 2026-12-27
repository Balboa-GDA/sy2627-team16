extends CharacterBody2D

##how fast bonita walks in pixels per second
@export var speed = 300.0

## how strong her jump is, more negative is higher
@export var jump_velocity = -400.0

## How fast she falls. Higher gravity = falls faster and jumps lower.
@export var gravity = 980.0

## grace period for jumping at edge of a ledge
@export var coyote_time = 0.1
var coyote_jump_timer = 0.0

## How long a jump press is remembered before landing, in seconds.
@export var jump_buffer_time = 0.1
var jump_buffer_timer = 0.0




func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta
		
	# Coyote time: on the floor, keep the grace clock full.
	if is_on_floor():
		coyote_jump_timer = coyote_time
	else:
		coyote_jump_timer -= delta # In the air, let the clock run down.
	
	# Jump buffer: remember a jump press for a moment.
	jump_buffer_timer -= delta
	
	if Input.is_action_just_pressed("jump"):
		jump_buffer_timer = jump_buffer_time
	
	# Handle jump.
	if jump_buffer_timer > 0 and coyote_jump_timer > 0:
		velocity.y = jump_velocity #just on y so jump happens, also velocity is Vector2 so needs x and y value, unless .x or .y used
		coyote_jump_timer = 0.0 # Empty it, so there's no free second jump, yet
		jump_buffer_timer = 0.0 # Use it then empty it

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()
