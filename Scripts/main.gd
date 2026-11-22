extends Node2D
class_name Game

@export var start_level : PackedScene
@export var first_level : PackedScene
@export var second_level : PackedScene
@export var theard_level : PackedScene
@export var CharacterScene : PackedScene

@export var ui: UI 
@onready var music: AudioStreamPlayer = $AudioStreamPlayer


var current_level : Node2D 
var character : Character


func _ready() -> void:
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("MouseButtonLeftAction") and !ui.menu.visible and !ui.main_menu.visible:
		_change_layers()


func _process(delta: float) -> void:
	pass
	

func _change_layers():
	
	current_level.change_layer()


func _on_room_changed(bounds: Rect2i):
	character.set_camera_bounds(bounds)


func load_level(level:PackedScene):
	if current_level :
		current_level.queue_free()
		await get_tree().create_timer(1).timeout
	current_level = level.instantiate()
	$LevelHolder.add_child(current_level)
	current_level.room_changed.connect(_on_room_changed)
	current_level.change_level.connect(_change_current_level)
	character.position = current_level.player_start_position
	character.stars_amount = 0
	_on_room_changed(current_level.start_camera_bounds)


func load_game(character_scene : PackedScene, level:PackedScene):
	if character:
		character.queue_free()
		
	character = character_scene.instantiate()
	add_child(character)
	character.death.connect(_on_character_death)
	character.stars_amount_changed.connect(_on_character_stars_amount_changed)
	load_level(level)
	music.play()


func _on_character_death() -> void:
	character.position = current_level.player_start_position
	_on_room_changed(current_level.start_camera_bounds)


func _on_character_stars_amount_changed(amount:int) -> void:
	ui.update_stars_label(amount)


func _on_ui_start_game() -> void:
	load_game(CharacterScene, start_level)
	if !character.hp_changed.is_connected(ui.hp_event):
		character.hp_changed.connect(ui.hp_event)
	get_tree().paused = false


func _on_ui_quit_to_menu() -> void:
	if current_level:
		current_level.queue_free()
		current_level = null
	if character:
		character.queue_free()
		character = null
	music.stop()
	get_tree().paused = false


func _on_ui_menu_closed() -> void:
	get_tree().paused = false


func _on_ui_menu_opened() -> void:
	get_tree().paused = true

func _change_current_level(id:int, stars: int):
	if character.stars_amount >= current_level.level_stars_amount:
		match id:
			0:
				ui.play_transition()
				load_level(first_level)
				_on_character_stars_amount_changed(0)
			1:
				ui.play_transition()
				load_level(second_level)
				_on_character_stars_amount_changed(0)
				
			2:
				ui.play_transition()
				load_level(theard_level)
				_on_character_stars_amount_changed(0)
				ui.coming_soon.show()
				
		
		
