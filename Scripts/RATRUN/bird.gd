extends Area2D

@export var height_variance_range : int = 80

func _ready():
	position.y += randi_range(0, height_variance_range)
