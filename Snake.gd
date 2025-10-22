extends Node2D

signal game_over

var body_segments = []
var direction = Vector2.RIGHT
var next_direction = Vector2.RIGHT
var grid_size = 20
var screen_size = Vector2(800, 600)
var move_timer = 0.0
var move_interval = 0.2


func _ready():
	# Initialize snake with 3 segments
	body_segments = [Vector2(100, 100), Vector2(80, 100), Vector2(60, 100)]
	draw_snake()


func _process(delta):
	move_timer += delta
	if move_timer >= move_interval:
		move_timer = 0.0
		move_snake()

	# Debug info
	if Input.is_action_just_pressed("move_up"):
		print("UP key detected!")
	elif Input.is_action_just_pressed("move_down"):
		print("DOWN key detected!")
	elif Input.is_action_just_pressed("move_left"):
		print("LEFT key detected!")
	elif Input.is_action_just_pressed("move_right"):
		print("RIGHT key detected!")


func _input(event):
	if event.is_action_pressed("move_up") and direction != Vector2.DOWN:
		next_direction = Vector2.UP
	elif event.is_action_pressed("move_down") and direction != Vector2.UP:
		next_direction = Vector2.DOWN
	elif event.is_action_pressed("move_left") and direction != Vector2.RIGHT:
		next_direction = Vector2.LEFT
	elif event.is_action_pressed("move_right") and direction != Vector2.LEFT:
		next_direction = Vector2.RIGHT


func move_snake():
	direction = next_direction

	# Calculate new head position
	var new_head = body_segments[0] + direction * grid_size

	# Check wall collision
	if (
		new_head.x < 0
		or new_head.x >= screen_size.x
		or new_head.y < 0
		or new_head.y >= screen_size.y
	):
		game_over.emit()
		return

	# Check self collision
	if is_position_occupied(new_head):
		game_over.emit()
		return

	# Add new head
	body_segments.insert(0, new_head)

	# Remove tail (unless growing)
	if not get_meta("growing", false):
		body_segments.pop_back()
	else:
		set_meta("growing", false)

	draw_snake()


func draw_snake():
	# Clear existing children
	for child in get_children():
		child.queue_free()

	# Draw each segment
	for i in range(body_segments.size()):
		var segment = ColorRect.new()
		segment.size = Vector2(grid_size - 2, grid_size - 2)
		segment.position = body_segments[i] + Vector2(1, 1)

		# Head is different color
		if i == 0:
			segment.color = Color.GREEN
		else:
			segment.color = Color.DARK_GREEN

		add_child(segment)


func grow():
	set_meta("growing", true)


func is_position_occupied(pos):
	return pos in body_segments


func reset():
	body_segments = [Vector2(100, 100), Vector2(80, 100), Vector2(60, 100)]
	direction = Vector2.RIGHT
	next_direction = Vector2.RIGHT
	draw_snake()
