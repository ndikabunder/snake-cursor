extends Node


func _ready():
	print("Testing input...")
	print("Press W, A, S, D or Arrow Keys to test movement")


func _input(event):
	if event.is_action_pressed("move_up"):
		print("UP pressed!")
	elif event.is_action_pressed("move_down"):
		print("DOWN pressed!")
	elif event.is_action_pressed("move_left"):
		print("LEFT pressed!")
	elif event.is_action_pressed("move_right"):
		print("RIGHT pressed!")
	elif event.is_action_pressed("restart"):
		print("RESTART pressed!")
