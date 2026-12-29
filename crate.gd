extends StaticBody2D

@export var break_r = 44
var broken = false
@onready var sp = $CollisionShape2D
@onready var sprite = $Sprite2D
@onready var frames = []
@onready var fps = 1
@onready var blastanim = $BlastAnim



func _ready() -> void:
	add_to_group("crates")
	if blastanim:
		blastanim.visible  = false
	
func blast(org: Vector2) -> bool:
	if broken:
		return false
	if global_position.distance_to(org) <= break_r:
		broken = true
		sp.set_deferred("disabled", true)
		GS.play_audio("crate", 0.1)
		if sprite:
			sprite.visible=false
		_play()
		return true
	return false
		
	
func _play():
	if blastanim:
		blastanim.visible = true
		blastanim.frame = 0
		blastanim.play()
		await blastanim.animation_finished
		queue_free()
		return
