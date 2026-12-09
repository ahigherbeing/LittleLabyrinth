extends CharacterBody3D


const SPEED = 1.0
const JUMP_VELOCITY = 1.5

var animated_sprite : AnimatedSprite3D

func _ready():
	animated_sprite = get_node_or_null("AnimatedSprite3D")
	if !animated_sprite:
		printerr("Player cannot find AnimatedSprite3D. Player will not be visible.")



func _physics_process(delta):
	# MOVEMENT
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir = Input.get_vector("left", "right", "forward", "back")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	move_and_slide()
	
	# ANIMATIONS
	if Input.is_action_just_pressed("forward"):
		animated_sprite.animation = "back"
	elif Input.is_action_just_pressed("back"):
		animated_sprite.animation = "forward"
	elif Input.is_action_just_pressed("left"):
		animated_sprite.animation = "left"
	elif Input.is_action_just_pressed("right"):
		animated_sprite.animation = "right"
	
	if input_dir == Vector2.ZERO:
		if !animated_sprite.animation.contains("_idle"):
			animated_sprite.animation = animated_sprite.animation + "_idle"
	
	if !animated_sprite.is_playing():
		animated_sprite.play()
