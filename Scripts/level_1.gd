extends Node2D

var is_layer1_active = true
@export var player_start_position : Vector2
@export var start_camera_bounds: Rect2i 

@onready var layer1 = $MapLayer
@onready var layer2 = $MapLayer2
@onready var chenge_effect: AudioStreamPlayer = $ChengeEffect

signal room_changed(bounds:Rect2i)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	layer2.modulate = Color(1,1,1,0.5)
	layer2.collision_enabled = false
	layer1.modulate = Color(1,1,1,1)
	layer1.collision_enabled = true
	
	for room in get_tree().get_nodes_in_group("rooms"):
		if is_ancestor_of(room):
			room.player_entered.connect(room_changed.emit)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func change_layer():
	chenge_effect.play()
	if is_layer1_active :
		var tween = create_tween()
		tween.set_parallel(true)
		tween.tween_property(layer1, "modulate", Color(0.9,0.9,0.9,0.4), 0.1)
		tween.tween_property(layer2, "modulate", Color(1,1,1,1), 0.1)
		layer1.collision_enabled = false
		layer2.collision_enabled = true
		is_layer1_active = false
	else: 
		var tween = create_tween()
		tween.set_parallel(true)
		tween.tween_property(layer2, "modulate", Color(0.9,0.9,0.9,0.4), 0.1)
		tween.tween_property(layer1, "modulate", Color(1,1,1,1), 0.1)
		layer2.collision_enabled = false
		layer1.collision_enabled = true
		is_layer1_active = true
