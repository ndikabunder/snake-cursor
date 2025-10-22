extends Node2D

var score = 0
var game_over = false
var grid_size = 20
var screen_size = Vector2(800, 600)

@onready var snake = $Snake
@onready var food = $Food
@onready var score_label = $UI/ScoreLabel
@onready var game_over_label = $UI/GameOverLabel
@onready var instructions_label = $UI/InstructionsLabel


func _ready():
	# Set up the game area
	randomize()
	update_score()
	spawn_food()

	# Connect signals
	snake.game_over.connect(_on_game_over)


func _process(_delta):
	# Check for food collision every frame
	if not game_over and snake.body_segments.size() > 0:
		if snake.body_segments[0] == food.position:
			_on_food_eaten()


func _input(event):
	if game_over and event.is_action_pressed("ui_accept"):
		restart_game()
	elif event.is_action_pressed("restart"):
		restart_game()


func _on_food_eaten():
	score += 10
	update_score()
	spawn_food()
	snake.grow()


func _on_game_over():
	game_over = true
	game_over_label.visible = true
	instructions_label.visible = false


func update_score():
	score_label.text = "Score: " + str(score)


func spawn_food():
	var max_x = int(screen_size.x / grid_size) - 1
	var max_y = int(screen_size.y / grid_size) - 1

	var food_pos = Vector2(randi_range(0, max_x) * grid_size, randi_range(0, max_y) * grid_size)

	# Make sure food doesn't spawn on snake
	while snake.is_position_occupied(food_pos):
		food_pos = Vector2(randi_range(0, max_x) * grid_size, randi_range(0, max_y) * grid_size)

	food.position = food_pos


func restart_game():
	score = 0
	game_over = false
	update_score()
	game_over_label.visible = false
	instructions_label.visible = true
	snake.reset()
	spawn_food()
