extends CharacterBody2D


const SPEED = 200
const JUMP_VELOCITY = -400.0
var ps = 0
var raw_s = 0
var tping = false

func _physics_process(delta: float) -> void:

	# Handle jump.
	

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if is_on_floor():
		ps = 0
		var direction := Input.get_axis("ui_left", "ui_right")
		
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		if Input.is_action_just_pressed("ui_accept") and is_on_floor():
			ps = get_platform_velocity().x
			velocity.y = JUMP_VELOCITY
	else:
		velocity += get_gravity() * delta
		var direction := Input.get_axis("ui_left", "ui_right")
		if direction:
			raw_s = abs(direction * SPEED + ps)
			if raw_s >= 300:
				velocity.x = direction * 50 + ps
			else:
				velocity.x = direction * SPEED + ps
		else:
			velocity.x = move_toward(velocity.x, ps, 50)
			
		

	move_and_slide()
