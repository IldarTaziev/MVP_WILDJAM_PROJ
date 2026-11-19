extends CanvasLayer
class_name UI

@onready var hp_bar: TextureProgressBar = %HPBar

var hp_value = 100:
	set(new_hp_value):
		hp_value = new_hp_value
		update_hp_bar()



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_hp_bar()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func update_hp_bar():
	hp_bar.value = hp_value

func hp_event(value:int):
	hp_value = value
