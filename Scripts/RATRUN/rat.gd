extends CharacterBody2D

@onready var ratrun = $".."


#const SPEED = 300.0
const INITIAL_JUMP_VELOCITY = -400.0


var jumping : bool = false


func _physics_process(delta):
	# Add the gravity.
	if is_on_floor():
		jumping = false
	else:
		velocity += get_gravity() * delta
	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = INITIAL_JUMP_VELOCITY
		jumping = true
	
	if jumping and !Input.is_action_pressed("ui_accept") and velocity.y < 0:
		velocity.y *= 0.5
		jumping = false
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	#var direction = Input.get_axis("ui_left", "ui_right")
	#if direction:
		#velocity.x = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
	
	move_and_slide()


func _on_area_2d_area_entered(area):
	if area.is_in_group("collectables"):
		ratrun.add_score()
		area.queue_free()
	if area.is_in_group("enemies"):
		ratrun.end_game()
