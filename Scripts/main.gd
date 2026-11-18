extends Node2D

var top_limit = 0
var bottom_limit = 368
var left_limit = 0
var right_limit = 530 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Character/Camera2D.limit_left = left_limit
	$Character/Camera2D.limit_top = top_limit
	$Character/Camera2D.limit_bottom = bottom_limit
	$Character/Camera2D.limit_right = right_limit


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("MouseButtonLeftAction"):
		_change_layers()
	

func _change_layers():
	$Level1.change_layer()
