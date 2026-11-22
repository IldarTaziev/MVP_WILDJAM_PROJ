extends CanvasLayer
class_name UI

signal start_game()
signal menu_opened()
signal menu_closed()
signal quit_to_menu()

@onready var hp_bar: TextureProgressBar = %HPBar
@onready var menu: Control = %Menu
@onready var main_menu: Control = %"Main Menu"
@onready var transition: ColorRect = %Transition
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var stars_label: Label = $Control/StarsLabel
@onready var coming_soon: Control = $Control/ComingSoon

var hp_value = 100:
	set(new_hp_value):
		hp_value = new_hp_value
		update_hp_bar()


func _input(event: InputEvent) -> void:
	if !main_menu.visible and event.is_action_pressed("ui_cancel"):
		menu.visible = !menu.visible
		if menu.visible:
			menu_opened.emit()
		else:
			menu_closed.emit()
			


func _ready() -> void:
	update_hp_bar()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func update_hp_bar():
	hp_bar.value = hp_value

func hp_event(value:int):
	hp_value = value


func _on_main_menu_start_game():
	start_game.emit()
	transition.show()
	animation_player.play("screen_transition")
	await animation_player.animation_finished
	transition.hide()



func _on_menu_main_menu() -> void:
	if animation_player.is_playing():
		await animation_player.animation_finished
	menu.hide()
	transition.show()
	animation_player.play_backwards("screen_transition")
	await animation_player.animation_finished
	transition.hide()
	menu_closed.emit()
	quit_to_menu.emit()
	main_menu.show()
	


func _on_menu_return_to_game() -> void:
	menu.hide()
	menu_closed.emit()

func update_stars_label(amount:int):
	stars_label.text = str(amount)

func play_transition():
	if animation_player.is_playing():
		await animation_player.animation_finished
	transition.show()
	animation_player.play("screen_transition")
	await animation_player.animation_finished
	transition.hide()


func _on_button_pressed() -> void:
	if animation_player.is_playing():
		await animation_player.animation_finished
	$Control/ComingSoon.hide()
	menu.hide()
	transition.show()
	animation_player.play_backwards("screen_transition")
	await animation_player.animation_finished
	transition.hide()
	menu_closed.emit()
	quit_to_menu.emit()
	main_menu.show()
