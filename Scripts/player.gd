extends CharacterBody3D

signal advance_dialogue

const SPEED = 1.0
const JUMP_VELOCITY = 1.5

var interaction_zone : Area3D = null
var animated_sprite : AnimatedSprite3D

var in_dialogue : bool = false

func _ready():
	animated_sprite = get_node_or_null("AnimatedSprite3D")
	if !animated_sprite:
		printerr("Player cannot find AnimatedSprite3D. Player will not be visible.")

func _input(event):
	if not in_dialogue:
		if event.is_action_pressed("ui_accept") and is_on_floor():
			velocity.y = JUMP_VELOCITY
		if event.is_action_pressed("interact") and interaction_zone:
			interaction_zone.call_activate()
	elif in_dialogue:
		if event.is_action_pressed("interact"):
			emit_signal("advance_dialogue")

func _physics_process(delta):
	if not in_dialogue:
		# MOVEMENT
		# Add the gravity.
		if not is_on_floor():
			velocity += get_gravity() * delta
		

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
		if Input.is_action_pressed("forward"):
			animated_sprite.animation = "back"
		elif Input.is_action_pressed("back"):
			animated_sprite.animation = "forward"
		elif Input.is_action_pressed("left"):
			animated_sprite.animation = "left"
		elif Input.is_action_pressed("right"):
			animated_sprite.animation = "right"
		
		if input_dir == Vector2.ZERO:
			if !animated_sprite.animation.contains("_idle"):
				animated_sprite.animation = animated_sprite.animation + "_idle"
		
		if !animated_sprite.is_playing():
			animated_sprite.play()


func set_interaction_zone(new_zone : Area3D):
	interaction_zone = new_zone

func clear_interaction_zone():
	interaction_zone = null
