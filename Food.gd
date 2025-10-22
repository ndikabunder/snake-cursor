extends Node2D

var grid_size = 20


func _ready():
	draw_food()


func draw_food():
	# Clear existing children
	for child in get_children():
		child.queue_free()

	# Draw food as a red square
	var food_rect = ColorRect.new()
	food_rect.size = Vector2(grid_size - 2, grid_size - 2)
	food_rect.position = Vector2(1, 1)
	food_rect.color = Color.RED
	add_child(food_rect)

