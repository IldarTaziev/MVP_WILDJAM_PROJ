extends Node2D

var is_layer1_active = true
@export var level_id : int
@export var level_stars_amount : int
@export var player_start_position : Vector2
@export var start_camera_bounds: Rect2i 

@onready var layer1: Node2D = %Layer1
@onready var layer2: Node2D = %Layer2

@onready var chenge_effect: AudioStreamPlayer = $ChengeEffect

signal room_changed(bounds:Rect2i)
signal change_level(id, stars_amount)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	layer2.modulate = Color(1,1,1,0.5)
	disable_physics_recursive(layer2)
	layer1.modulate = Color(1,1,1,1)
	enable_physics_recursive(layer1)
	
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
		disable_physics_recursive(layer1)
		enable_physics_recursive(layer2)
		is_layer1_active = false
	else: 
		var tween = create_tween()
		tween.set_parallel(true)
		tween.tween_property(layer2, "modulate", Color(0.9,0.9,0.9,0.4), 0.1)
		tween.tween_property(layer1, "modulate", Color(1,1,1,1), 0.1)
		disable_physics_recursive(layer2)
		enable_physics_recursive(layer1)
		is_layer1_active = true

func disable_physics_recursive(node:Node):
	if node is TileMapLayer:
		node.collision_enabled = false
	if node is CollisionShape2D:
		node.set_deferred("disabled", true)
	for child in node.get_children():
		disable_physics_recursive(child)

func enable_physics_recursive(node:Node):
	if node is TileMapLayer:
		node.collision_enabled = true
	if node is CollisionShape2D:
		node.set_deferred("disabled", false)
	for child in node.get_children():
		enable_physics_recursive(child)
		


func _on_portal_player_entered() -> void:
	change_level.emit(level_id, level_stars_amount)
