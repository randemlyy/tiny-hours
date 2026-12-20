class_name OrderBoard
extends Node

signal changed(remaining: Dictionary)
signal completed

@export var required_items: Array[StringName] = []

var _remaining: Dictionary = {}
var _total := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_remaining = _count(required_items)
	_total = required_items.size()
	changed.emit(_remaining)

func remaining() -> Dictionary:
	return _remaining

func deposit(item_id: StringName) -> bool:
	if _remaining.get(item_id, 0) <= 0:
		return false
	
	_remaining[item_id] -=  1
	_total -= 1
	changed.emit(_remaining)
	if _total == 0:
		completed.emit()
	return true

func _count(ids: Array[StringName]) -> Dictionary:
	var counts := {}
	for id in ids:
		counts[id] = counts.get(id, 0) + 1
	return counts


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
