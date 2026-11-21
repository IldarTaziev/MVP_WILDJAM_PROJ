extends Area2D

var _idle_tween : Tween
@onready var sprite_2d: Sprite2D = $Sprite2D

func start_idle_pulse():
	_idle_tween = create_tween().set_loops()
	_idle_tween.tween_property(sprite_2d, "scale", Vector2(1.1,1.1), 0.7).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_idle_tween.tween_property(sprite_2d, "scale", Vector2(1,1), 0.7).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)


func start_idle_rotation():
	_idle_tween = create_tween().set_loops()
	_idle_tween.tween_property(sprite_2d, "rotation", TAU, 2.5).set_trans(Tween.TRANS_LINEAR)


func _ready() -> void:
	#start_idle_pulse()
	start_idle_rotation()



func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Character"):
		if _idle_tween and _idle_tween.is_valid():
			_idle_tween.kill()
		var target = body.global_position
		var tw = create_tween().set_parallel(true)
		tw.tween_property(self,"global_position", target, 0.25).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		tw.tween_property(sprite_2d,"scale", Vector2(0.3,0.3), 0.25).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		tw.tween_property(sprite_2d,"modulate:a", 0, 0.25)
		await tw.finished
		body.collected()
		queue_free()
