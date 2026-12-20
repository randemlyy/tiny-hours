class_name Item
extends RigidBody3D

const LAYER_FREE := 1 << 0
const LAYER_HELD := 1 << 3
const MASK_FREE := 1 << 0

@export var item_id: StringName = &"poop"

func set_held(held: bool) -> void:
	freeze = held
	collision_layer = LAYER_HELD if held else LAYER_FREE
	collision_mask = 0 if held else MASK_FREE
