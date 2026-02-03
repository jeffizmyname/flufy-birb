extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -300.0

const jump_sound = preload("res://jump.wav")


func _ready() -> void:
	$audio.stream = jump_sound

func _process(delta: float) -> void:
	if Global.dead:
		position.y = get_viewport_rect().size.y/2
		if Input.is_action_just_pressed("ui_accept"):
			Global.dead = false
			set_collision_layer_value(2, true)
			set_collision_mask_value(2, true)

func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	if not is_on_floor() and not Global.dead:	
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = JUMP_VELOCITY
		
		$audio.play()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	#var direction := Input.get_axis("ui_left", "ui_right")
	#if direction:
		#velocity.x = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)

	var collision = move_and_collide(velocity * delta)
	if collision:
		Global.dead = true
		Global.score_reset()
		set_collision_layer_value(2, false)
		set_collision_mask_value(2, false)
