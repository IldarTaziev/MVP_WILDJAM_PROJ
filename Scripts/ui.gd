extends CanvasLayer
class_name UI

@onready var hp_bar: TextureProgressBar = %HPBar
@onready var MUSIC_BUS_ID = AudioServer.get_bus_index("Music")
@onready var SFX_BUS_ID = AudioServer.get_bus_index("SFX")
@onready var menu: Control = %Menu

var hp_value = 100:
	set(new_hp_value):
		hp_value = new_hp_value
		update_hp_bar()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		menu.visible = !menu.visible


func _ready() -> void:
	update_hp_bar()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func update_hp_bar():
	hp_bar.value = hp_value

func hp_event(value:int):
	hp_value = value


func _on_music_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(MUSIC_BUS_ID, linear_to_db(value))
	AudioServer.set_bus_mute(MUSIC_BUS_ID, value < .05)


func _on_sfx_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(SFX_BUS_ID, linear_to_db(value))
	AudioServer.set_bus_mute(SFX_BUS_ID, value < .05)
