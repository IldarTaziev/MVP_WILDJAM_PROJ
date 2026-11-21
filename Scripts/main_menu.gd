extends Control

signal start_game()

@onready var buttons_v_box: VBoxContainer = %ButtonsVBox

func _ready() -> void:
	focus_button()


func _on_start_game_button_pressed() -> void:
	start_game.emit()
	hide()


func _on_options_button_pressed() -> void:
	pass # Replace with function body.


func _on_credits_button_pressed() -> void:
	pass # Replace with function body.


func _on_quit_game_button_pressed() -> void:
	get_tree().quit()


func _on_visibility_changed() -> void:
	if visible:
		focus_button()


func focus_button():
	if buttons_v_box:
		var button : Button = buttons_v_box.get_child(0)
		if button is Button:
			button.grab_focus() 
