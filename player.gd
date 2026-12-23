extends CharacterBody2D

var speed = 180
var jp = -320
var g = 900


#coyote
var ct = 0
var ct_max=0.1
var jb = 0
var jb_max = 0.1




func _physics_process(delta: float) -> void:
	
	
	if is_on_floor_only():
		ct = ct_max
	else:
		ct = max(ct-delta, 0.0)
		velocity.y += g * delta
		
	if Input.is_action_just_pressed("jump"):
		jb = jb_max
	else: 
		jb = max(jb-delta, 0)
	
	if jb > 0 and ct > 0:
		velocity.y = jp
		jb = 0
		ct = 0
		
	if Input.is_action_just_released("jump") and velocity.y < -120:
		velocity.y *= 0.5
		
	var x = Input.get_axis("move_left", "move_right")
	if x != 0:
		velocity.x = x * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		
		
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
		
	move_and_slide()
		
		
