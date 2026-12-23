extends Area2D

@onready var cd = $Cd
@onready var sp = $Sprite2D
@onready var col = $CollisionShape2D
var on = true


func _ready() -> void:
	body_entered.connect(_hit)
	cd.timeout.connect(_back)
	
func _hit(b):
	if not on  or b.name != "Player":
		return
	if "has_shell" in b:
		b.has_shell = true
	on = false
	sp.visible = false
	col.set_deferred("disabled",true)
	cd.start()


func _back():
	on = true
	sp.visible = true
	col.set_deferred("disabled", false)
