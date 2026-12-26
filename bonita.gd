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


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta
		
	## coyote jump details i think i need a timer too though
	if is_on_floor():
		coyote_jump_timer = coyote_time
	else:
		coyote_jump_timer -= delta #changed to delta but the line numbers don't match here and in claude

	# Handle jump.
	if Input.is_action_just_pressed("jump") and coyote_jump_timer > 0:
		velocity.y = jump_velocity #no jump though, how
		coyote_jump_timer = 0.0

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()
