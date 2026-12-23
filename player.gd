extends CharacterBody2D

var speed = 180
var jp = -320
var g = 900

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += g * delta
		
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jp
	var x = Input.get_axis("ui_left", "ui_right")
	if x != 0:
		velocity.x = x * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	move_and_slide()
		
		
