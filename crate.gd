extends StaticBody2D

@export var break_r = 44
var broken = false
@onready var sp = $CollisionShape2D



func _ready() -> void:
	add_to_group("crates")
	
	
func blast(org: Vector2) -> bool:
	if broken:
		return false
	if global_position.distance_to(org) <= break_r:
		broken = true
		sp.set_deferred("disabled", true)
		visible = false
		GS.play_audio("crate", 0.1)
		
		return true
	return false
		
	
