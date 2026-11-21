extends Area2D

var prepared = true
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D




func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Character"):
		body.add_jump_pop(self)


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Character"):
		body.remove_jump_pop(self)

func work():
	animated_sprite_2d.play("default")
	prepared = false
	$ReadyTimer.start()

func _on_ready_timer_timeout() -> void:
	animated_sprite_2d.play_backwards("default")
	await animated_sprite_2d.animation_finished
	prepared = true
	
	
