class_name CarryController
extends Node

@export var player: Node3D
@export var reach := 0.35
@export var hold_offset := Vector3(0, 0.12, 0)

var _held: Item = null

func _physics_process(delta: float) -> void:
	if _held and not is_instance_valid(_held):
		_held = null
	
	if Input.is_action_just_pressed("Interact"):
		if _held:
			_held.set_held(false)
			_held = null
		else:
			_grab(_nearest_item())
	
	if _held:
		_held.global_position = player.global_position + hold_offset
	
func _grab(item: Item) -> void:
	if item == null:
		return
	
	_held = item
	item.set_held(true)

func _nearest_item() -> Item:
	var closest: Item = null
	var best := reach
	for node in get_tree().get_nodes_in_group("items"):
		var item := node as Item
		if item == null:
			continue
		
		var distance := item.global_position.distance_to(player.global_position)
		if distance < best:
			best = distance
			closest = item
	return closest
