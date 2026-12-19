extends Control

#@export var bg_scroll_speed : float = 20.0

var game : Node2D
var player : CharacterBody2D
#var scrolling_bg : TextureRect
#var reset_pos : Vector2

# Called when the node enters the scene tree for the first time.
func _ready():
	game = get_parent()
	player = get_node("../Rat")
	#scrolling_bg = get_node("Background/ScrollingBg")
	#reset_pos = scrolling_bg.position
	show()


func _input(event):
	if event.is_action_pressed("ui_accept"):
		hide()
		game.game_start = true
		player.process_mode = Node.PROCESS_MODE_INHERIT


#func _process(delta):
	#if visible:
		#scrolling_bg.position += Vector2(bg_scroll_speed, bg_scroll_speed) * delta
		#if scrolling_bg.position.y > 0:
			#scrolling_bg.position = reset_pos
