extends Area2D

@export var bounds:Rect2i
signal player_entered(bounds:Rect2i)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Character"):
		player_entered.emit(bounds)
