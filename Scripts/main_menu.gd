extends Control


var play_button : Button
var exit_button : Button


# Called when the node enters the scene tree for the first time.
func _ready():
	play_button = get_node("VBoxContainer/VBoxContainer/Button")
	if play_button:
		play_button.connect("pressed", play_game)
	else:
		printerr("Main menu could not find play button path.")
	exit_button = get_node_or_null("VBoxContainer/VBoxContainer/Button3")
	if exit_button:
		exit_button.connect("pressed", exit_game)
	else:
		printerr("Main menu could not find exit button path.")


func play_game():
	get_tree().change_scene_to_file("res://Scenes/world.tscn")

func exit_game():
	get_tree().quit()
