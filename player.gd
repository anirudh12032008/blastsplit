extends CharacterBody2D

var speed = 180
var jp = -320
var g = 900


#coyote
var ct = 0
var ct_max=0.1
var jb = 0
var jb_max = 0.1
var bb = 0
var bb_max = 0.12

var has_shell = true
var blast_force = 390
var hitstop = 0
var max_shells = 2
var shells = 2
var touchholds = 0
var touchcd = 0
@export var ts: PackedScene
var trail: CPUParticles2D

func _ready() -> void:
	set_trail(ts)
	tmode = DisplayServer.is_touchscreen_available()
	aim_stick.visible =tmode
	
	#for btn in get_tree().get_nodes_in_group("Touch"):
	#	if btn is TouchScreenButton and btn.name != "BtnShoot":
	#		btn.pressed.connect(_on)
	#		btn.released.connect(_off)
	#		#print("connected touch btn")
			
func _on():
	touchholds += 1
	touchcd = 0.12
func _off():
	touchholds = max(touchholds-1, 0)
	touchcd = 0.12
func _unhandled_input(event: InputEvent) -> void:
	if event.device == InputEvent.DEVICE_ID_EMULATION:
		return
	if event is InputEventMouse:
		tmode = false
	if event.is_action_pressed("shoot"):
		bb = bb_max
		
		
		
func _aimflicked(dir: Vector2):
	tmode = true
	tdir = dir.normalized()
	bb=bb_max

@onready var gun = $Gun/GunSprite
@onready var Mgun = $Gun
@onready var king = $squash/Sprite2D
@onready var anim = $squashanim
@onready var fx = $Shellfx
@onready var flash = $Gun/Flash
@onready var aim_stick = $"../MobileUI/Touchaim"
var tmode = false
var tdir = Vector2.DOWN
var ft = 0
#func _is_over_Touch(pos: Vector2)->bool:
#	for btn in get_tree().get_nodes_in_group("Touch"):
#		if btn is TouchScreenButton and btn.is_pressed():
#			return true
#		if btn is TouchScreenButton and btn.visible and btn.shape:
#			var c = btn.get_viewport().get_canvas_transform().affine_inverse()
#			var cpos = c * pos
#			var local = btn.get_global_transform().affine_inverse() * cpos
#			var rect = btn.shape.get_rect()
#			if btn.shape_centered:
#				rect.position -= rect.size*0.5
#			if rect.has_point(local):
#				return true
	#return false

func _physics_process(delta: float) -> void:
	
	
	
	if hitstop>0:
		hitstop -= delta
		return
	ft = max(ft-delta, 0)
	flash.visible = ft > 0
	var aim = get_global_mouse_position()
	var stick = Input.get_vector("aim_left", "aim_right","aim_up", "aim_down")
	if stick!= Vector2.ZERO:
		tmode = true
		tdir = stick.normalized()
	if tmode:
		aim = global_position+ tdir *100
	var left = aim.x < global_position.x
	king.flip_h = left
	gun.flip_v = left
	#gun.position.y = -3 if left else 3
	gun.position.x = move_toward(gun.position.x,10,40*delta)
	Mgun.look_at(aim)
	
	
	if is_on_floor():
		ct = ct_max
		shells = max_shells
	else:
		ct = max(ct-delta, 0.0)
		velocity.y += g * delta
		
		
	#if touchcd>0:
	#	touchcd = max(touchcd-delta, 0)
		
	if Input.is_action_just_pressed("jump"):
		jb = jb_max
	else: 
		jb = max(jb-delta, 0)
	
	#if Input.is_action_just_pressed("shoot"):
	#	if touchholds>0 or touchcd >0:
	#		pass
	#	else:
	#		#GS.play_audio("shoot", 0.08)
	#		
	#		bb = bb_max
	#else:
	bb = max(bb-delta, 0)
	
	if jb > 0 and ct > 0:
		velocity.y = jp
		pop("jump")
		jb = 0
		ct = 0
		
	if Input.is_action_just_released("jump") and velocity.y < -120:
		velocity.y *= 0.5
		
	var x = Input.get_axis("move_left", "move_right")
	if x != 0:
		if abs(velocity.x) < speed or sign(velocity.x) != x:
			velocity.x = x * speed
	else:
#		now i'll add some coooooll physicsss
		var fric =  speed * (12.0 if is_on_floor() else 1.5)
		velocity.x = move_toward(velocity.x, 0, fric * delta)
		
		
		
		
		
	
	if bb>0 and shells>0:
		
		var d = (aim - global_position).normalized()
		if d == Vector2.ZERO:
			d = Vector2.DOWN
		velocity = -d *blast_force
		shells -= 1
		ft = 0.06
		flash.visible = true
		flash.rotation = randf_range(-0.4, 0.4)
		#fx.direction = Vector2( 1 if d.x <0 else-1,1.5).normalized()
		fx.global_position = gun.global_position
		fx.global_rotation = d.angle()
		fx.direction= Vector2.RIGHT
		fx.restart()
		pop("shoot")
		#flash.scale = Vector2(0.001, 0.001)
		gun.position.x = 5
		ct = 0
		bb = 0
		hitstop = 0.04
		GS.play_audio("shoot", 0.08)
		get_tree().call_group("camera", "shake", 2)
		for crate in get_tree().get_nodes_in_group("crates"):
			if crate.has_method("blast") and crate.blast(global_position):
				get_tree().call_group("camera", "shake", 4)
	has_shell = shells >0
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
	
	var y = is_on_floor()
	var s = velocity.y
	
	move_and_slide()
	if is_on_floor() and not y and s > 150:
		pop("land")
	trail.emitting = velocity.length()> 60



func set_trail(s: PackedScene):
	if trail:
		trail.queue_free()
	trail = s.instantiate()
	add_child(trail)
	

func pop(a: String):
	anim.stop()
	anim.play(a)
		


#func _on_touchaim_flicked(input_vector: Vector2) -> void:
#	pass # Replace with function body.
