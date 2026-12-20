class_name DepositArea
extends Area3D

@export var board: OrderBoard

func _physics_process(_delta: float) -> void:
	for body in get_overlapping_bodies():
		var item := body as Item
		if item and board.deposit(item.item_id):
			item.queue_free()
