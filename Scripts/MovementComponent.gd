class_name MovementComponent
extends Node

#Variables
@export_category("Movement")
@export var speed:float = 6.0
@export var jumpForce:float = 6.0

@export var groundRay:RayCast3D
@export var pivot:Node3D

func start():
	pass

func update(delta):
	pass

func physics_update(delta, inputDir:Vector2, isJump:bool, body:RigidBody3D):
	#Jumping
	if isJump and groundRay.is_colliding():
		body.linear_velocity.y = jumpForce
	#Moving the body based on the input direction and speed
	var moveDir = (pivot.global_transform.basis * Vector3(inputDir.x, 0, inputDir.y)).normalized()

	body.linear_velocity.x = moveDir.x * speed
	body.linear_velocity.z = moveDir.z * speed
	pass
