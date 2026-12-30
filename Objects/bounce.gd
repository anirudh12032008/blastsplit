extends Area2D
@export var bounce_vel = -520
@export var refill = true

func _ready() -> void:
	body_entered.connect(_bounce)
	
func _bounce(body: Node2D)->void:
	if body.name != "Player":
		return
	body.velocity.y = bounce_vel
	GS.play_audio("bounce", 0.04)
	if "ct" in body:
		body.ct = body.ct_max
		
	
	if refill and "shells" in body and "max_shells" in body:
		body.shells = body.max_shells
		body.has_shell = true
	
