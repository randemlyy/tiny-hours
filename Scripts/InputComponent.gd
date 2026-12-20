class_name InputComponent
extends Node

#Variables
var moveDir = Vector2.ZERO
var jump = false
var interact = false
var quit = false

func start():
	pass

func update(delta):
	pass

func input_update(event):
	moveDir = Input.get_vector("Left", "Right", "Forward", "Backward")
	jump = Input.is_action_just_pressed("Jump")
	interact = Input.is_action_just_pressed("Interact")
	quit = Input.is_action_just_pressed("Quit")

func physics_update(delta):
	pass
