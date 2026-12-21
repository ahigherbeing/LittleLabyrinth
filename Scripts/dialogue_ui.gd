extends Control

##The length of time in seconds to display one character of the dialogue text
@export var text_tween_speed : float = 0.06
##The amount of extra characters that need to show for the voice sound to play once
@export_range(0,4) var voice_play_interval : int
##The x position of the character portrait displayed on the left side during dialogue
@export var leftside_portrait_xpos : float = 58
##The x position of the character portrait displayed on the right side during dialogue
@export var rightside_portrait_xpos : float = 265

var text_display : RichTextLabel
var current_dialogue : Dialogue
var dialogue_index : int = 0
var char_portrait_border : AnimatedSprite2D
var char_portrait : AnimatedSprite2D
var current_char : int = 1
var player : CharacterBody3D
var dialogue_display_tween : Tween
var voice_player : AudioStreamPlayer
var current_chars_displayed : int
var old_chars_displayed : int

func _ready():
	hide()
	player = get_tree().get_first_node_in_group("player")
	player.connect("advance_dialogue", play_dialogue)
	text_display = get_node("SpeechBox/MarginContainer/TextDisplay")
	char_portrait_border = get_node("CharPortraitBorder")
	char_portrait = get_node("CharPortraitBorder/CharacterPortrait")
	voice_player = get_node("VoicePlayer")

func start(new_dialogue : Dialogue):
	show()
	current_dialogue = new_dialogue
	dialogue_index = 0
	player.in_dialogue = true
	
	play_dialogue(dialogue_index)


func play_dialogue(index : int = dialogue_index):
	if dialogue_display_tween and dialogue_display_tween.is_running():
		dialogue_display_tween.custom_step(INF)
		return
	text_display.visible_characters = 0
	current_chars_displayed = 0
	old_chars_displayed = 0
	text_display.text = interpret_dialogue_string(index)
	var text_length = text_display.text.length()
	var tween_length = text_tween_speed * text_length
	dialogue_display_tween = create_tween()
	char_portrait_border.play()
	char_portrait.play()
	dialogue_display_tween.tween_property(text_display, "visible_characters", text_length, tween_length)
	dialogue_index += 1
	await dialogue_display_tween.finished
	#char_portrait_border.pause()
	char_portrait.pause()


func interpret_dialogue_string(index : int) -> String:
	var new_string : String
	var first_char : String
	if index < current_dialogue.dialogue_text.size():
		new_string = current_dialogue.dialogue_text[index]
		first_char = current_dialogue.dialogue_text[index][0]
	else:
		end_dialogue()
	if first_char == "1" or first_char == "2":
		new_string = new_string.substr(1)
		current_char = int(first_char)
	
	if current_char == 1:
		move_dialogue_box(false)
		char_portrait.sprite_frames = current_dialogue.character_1.sprite_frames
	if current_char == 2:
		move_dialogue_box(true)
		char_portrait.sprite_frames = current_dialogue.character_2.sprite_frames
	
	return new_string


func move_dialogue_box(to_right_side : bool):
	if to_right_side:
		char_portrait_border.flip_h = true
		for child in char_portrait_border.get_children():
			child.flip_h = true
		char_portrait_border.position.x = rightside_portrait_xpos
	else:
		char_portrait_border.flip_h = false
		for child in char_portrait_border.get_children():
			child.flip_h = false
		char_portrait_border.position.x = leftside_portrait_xpos


func end_dialogue():
	player.in_dialogue = false
	hide()


func _process(_delta):
	if visible:
		current_chars_displayed = text_display.visible_characters
		if current_chars_displayed != old_chars_displayed:
			play_voice()
		if old_chars_displayed < current_chars_displayed - voice_play_interval:
			old_chars_displayed = text_display.visible_characters


func play_voice():
	if current_char == 1:
		voice_player.stream = current_dialogue.character_1.character_voice.pick_random()
		voice_player.play()
	else:
		voice_player.stream = current_dialogue.character_2.character_voice.pick_random()
		voice_player.play()
