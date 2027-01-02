extends CanvasLayer
@onready var resume = $Center/VBoxContainer/Resume
@onready var restart = $Center/VBoxContainer/Restart
@onready var menu = $Center/VBoxContainer/Menu
func _ready() -> void:
	hide()
	resume.pressed.connect(_toggle)
	restart.pressed.connect(_restart)
	menu.pressed.connect(_menu)
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		_toggle()

func _toggle():
	if get_tree().paused and not visible:return
	visible = not visible
	get_tree().paused = visible
func _restart():
	_toggle()
	get_tree().reload_current_scene()
func _menu():
	_toggle()
	get_tree().change_scene_to_file("res://home.tscn")
