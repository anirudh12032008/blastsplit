extends CanvasLayer

@onready var p = $"../Player"
@onready var lib = $Label
func _process(delta: float) -> void:
	lib.text = "SHELL: " + str(p.has_shell)
