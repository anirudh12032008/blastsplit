extends Camera2D
var p  = 0

func _ready() -> void:
	add_to_group("camera")
func shake(amt: float):
	p = max(p,amt)
	
	
func _process(delta: float) -> void:
	p = move_toward(p,0, 20*delta)
	offset = Vector2(randf_range(-p, p),randf_range(-p,p))
