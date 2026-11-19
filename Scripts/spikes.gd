extends Area2D
class_name Spikes


var damage = 20



#func _on_body_entered(body: Node2D) -> void:
#	if body.is_in_group("Character"):
#		body.damage(damage)


func _on_area_entered(area: Area2D) -> void:
	if area.name == "DamageArea":
		area.get_parent().damage(damage)
