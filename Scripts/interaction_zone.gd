extends Area3D

signal activate

@export var width : float = 0.5
@export var height : float = 1.0

func _ready():
	connect("body_entered", _on_body_entered)
	connect("body_exited", _on_body_exited)
	var parent = get_parent()
	connect("activate", parent.activate)
	set_collision_shape_size()

func _on_body_entered(body : Node3D):
	if body.is_in_group("player"):
		body.set_interaction_zone(self)

func _on_body_exited(body : Node3D):
	if body.is_in_group("player"):
		body.clear_interaction_zone()

func call_activate():
	emit_signal("activate")

func set_collision_shape_size():
	var collision_shape : CollisionShape3D = get_node("CollisionShape3D")
	collision_shape.shape.height = height
	collision_shape.shape.radius = width
