extends Area2D


@export var walk_speed : float = 14.0

var animated_sprite_2d : AnimatedSprite2D

func _ready():
	animated_sprite_2d = get_node("AnimatedSprite2D")
	animated_sprite_2d.flip_h = randi_range(0,1)

func _physics_process(delta):
	if animated_sprite_2d.flip_h:
		position.x -= walk_speed * delta
	else:
		position.x += walk_speed * delta
