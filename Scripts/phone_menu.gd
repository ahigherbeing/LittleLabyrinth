extends Control

## How many menu options there are
@export var menu_option_count : int = 5
## Make sure these are in the same order as the menus
@export var menu_activation_sounds : Array[AudioStream]
## Sound to play when changing menus
@export var switch_menu_sound : AudioStream

var animated_menu_sprites : AnimatedSprite2D
var audio_stream_player : AudioStreamPlayer

var current_menu_selection : int = 1

func _ready():
	animated_menu_sprites = get_node("AnimatedMenuSprites")
	audio_stream_player = get_node("AudioStreamPlayer")
	animated_menu_sprites.connect("animation_finished", _on_animated_menu_sprites_animation_finished)


func _input(event):
	if visible:
		if event.is_action_pressed("pause"):
			get_tree().paused = false
			hide()
		if event.is_action_pressed("left"):
			if current_menu_selection != 1:
				current_menu_selection -= 1
				update_menu()
		if event.is_action_pressed("right"):
			if current_menu_selection != menu_option_count:
				current_menu_selection += 1
				update_menu()
		if event.is_action_pressed("ui_accept"):
			activate_menu()
	else:
		if event.is_action_pressed("pause"):
			get_tree().paused = true
			show()


func update_menu():
	audio_stream_player.stream = switch_menu_sound
	audio_stream_player.play()
	match current_menu_selection:
		1:
			animated_menu_sprites.animation = "ITEMS"
		2:
			animated_menu_sprites.animation = "CONTACTS"
		3:
			animated_menu_sprites.animation = "CAMERA"
		4:
			animated_menu_sprites.animation = "MUSIC"
		5:
			animated_menu_sprites.animation = "RATRUN"


func activate_menu():
	audio_stream_player.stream = menu_activation_sounds[current_menu_selection - 1]
	audio_stream_player.play()
	animated_menu_sprites.play()


func _on_animated_menu_sprites_animation_finished():
	if animated_menu_sprites.animation == "RATRUN":
		get_tree().paused = false
		get_tree().change_scene_to_file("res://Scenes/RATRUN/ratrun.tscn")
