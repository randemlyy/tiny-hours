extends Label

@export var board: OrderBoard

func _ready() -> void:
	board.changed.connect(_render)
	_render(board.remaining())
	
func _render(remaining: Dictionary) -> void:
	var parts := PackedStringArray()
	for id in remaining:
		if remaining[id] > 0:
			parts.append("%s x%d" % [id, remaining[id]])
	if parts.is_empty():
		text = "ay order complete"
	else:
		text = ", ".join(parts)
