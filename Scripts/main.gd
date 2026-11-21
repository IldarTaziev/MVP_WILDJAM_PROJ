extends Node2D
class_name Game

@export var start_level : PackedScene
@export var ui: UI 
var current_level : Node2D 

@onready var character = $Character


func _ready() -> void:
	load_level(start_level)
	if !character.hp_changed.is_connected(ui.hp_event):
		character.hp_changed.connect(ui.hp_event)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("MouseButtonLeftAction") and !ui.menu.visible:
		_change_layers()


func _process(delta: float) -> void:
	pass
	

func _change_layers():
	
	current_level.change_layer()


func _on_room_changed(bounds: Rect2i):
	$Character.set_camera_bounds(bounds)


func load_level(scene:PackedScene):
	if current_level :
		current_level.queue_free()
	current_level = scene.instantiate()
	$LevelHolder.add_child(current_level)
	current_level.room_changed.connect(_on_room_changed)
	character.position = current_level.player_start_position
	_on_room_changed(current_level.start_camera_bounds)
	


func _on_character_death() -> void:
	pass # Replace with function body.
