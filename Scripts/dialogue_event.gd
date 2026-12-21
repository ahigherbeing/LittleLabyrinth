extends Node3D

@export var dialogue : Dialogue
var dialogue_ui : Control

func _ready():
	dialogue_ui = get_tree().get_first_node_in_group("dialogue_ui")

func activate():
	dialogue_ui.start(dialogue)
