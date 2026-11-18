extends Node2D

var layer = true
@onready var layer1 = $MapLayer
@onready var layer2 = $MapLayer2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	layer2.modulate = Color(1,1,1,0.5)
	layer2.collision_enabled = false
	layer1.modulate = Color(1,1,1,1)
	layer1.collision_enabled = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func change_layer():
	if layer :
		var tween = create_tween()
		tween.set_parallel(true)
		tween.tween_property(layer1, "modulate", Color(0.9,0.9,0.9,0.4), 0.1)
		tween.tween_property(layer2, "modulate", Color(1,1,1,1), 0.1)
		layer1.collision_enabled = false
		layer2.collision_enabled = true
		layer = false
	else: 
		var tween = create_tween()
		tween.set_parallel(true)
		tween.tween_property(layer2, "modulate", Color(0.9,0.9,0.9,0.4), 0.1)
		tween.tween_property(layer1, "modulate", Color(1,1,1,1), 0.1)
		layer2.collision_enabled = false
		layer1.collision_enabled = true
		layer = true
	
