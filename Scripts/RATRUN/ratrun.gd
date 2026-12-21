extends Node2D

@export var starting_speed : float = 1.0
@export var speed_increase_rate : float = 0.005
@export var max_speed : float = 7.0
@export var scene_spawn_frequency : float = 1.4
@export var scene_spawn_freq_range : float = 0.4
@export var scene_deletion_x_position : int = -500
@export var highscore_text : String = "High "
@export var currentscore_text : String = "Score "
@export var scenes : Array[PackedScene]

var high_score : int = 0
var current_score : int = 0

var speed : float
var scrolling_level : Node2D
var scene_spawn_counter : float
var highscore_display : Label
var score_display : Label
var game_over : bool = false
var game_start : bool = false

func _ready():
	scrolling_level = get_node("ScrollingLevel")
	highscore_display = get_node("ScoreUI/HighScoreDisplay")
	score_display = get_node("ScoreUI/CurrentScoreDisplay")
	speed = starting_speed
	highscore_display.text = highscore_text + str(GlobalData.rat_run_highscore)
	score_display.text = currentscore_text + str(current_score)

func _process(delta):
	if !game_over and game_start:
		scene_spawn_counter += delta * speed
		if scene_spawn_counter >= scene_spawn_frequency:
			scene_spawn_counter = randf_range(-scene_spawn_freq_range, scene_spawn_freq_range)
			spawn_random_scene()
			if speed < max_speed:
				speed += speed_increase_rate
		for child in scrolling_level.get_children():
			child.position.x -= speed
			if child.position.x <= scene_deletion_x_position:
				child.queue_free()
				print("Freed scene: " + child.name)
	
	


func spawn_random_scene():
	var new_scene = scenes.pick_random().instantiate()
	scrolling_level.add_child(new_scene)
	print("Instantiated scene: " + new_scene.name)


func add_score():
	current_score += 100
	score_display.text = currentscore_text + str(current_score)
	if current_score > high_score:
		high_score = current_score


func end_game():
	get_tree().paused = true
	game_over = true
	if high_score:
		GlobalData.rat_run_highscore = high_score
		highscore_display.text = highscore_text + str(GlobalData.rat_run_highscore)

func _input(event):
	if game_over and event.is_action_pressed("ui_accept"):
		for child in scrolling_level.get_children():
			child.queue_free()
		speed = starting_speed
		current_score = 0
		score_display.text = currentscore_text + str(current_score)
		get_tree().paused = false
		game_over = false
	
	
	
