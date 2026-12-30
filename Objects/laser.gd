extends Area2D

@export var moving = false
@export var offset = Vector2(64,0)
@export var speed = 3
@export var pulse = false
@export var active = 1.1
@export var inactive = 2.2

var base = Vector2.ZERO
var phase = 0
var timer = 0
var on = true
@onready var sp = $Sprite2D
@onready var col = $CollisionShape2D
func _ready() -> void:
	base = global_position
	body_entered.connect(_hit)

func _hit(body: Node2D)->void:
	if body.name != "Player": return
	var room = get_parent()
	while room != null and not room.has_signal("die"):
		room = room.get_parent()
	if room != null:
		room.emit_signal("die")
	elif get_tree().current_scene and get_tree().current_scene.has_method("on_player_died"):
		get_tree().current_scene._die()
	else:
		get_tree().reload_current_scene()
		
		
func _physics_process(delta: float) -> void:
	if moving and offset!= Vector2.ZERO:
		phase += delta * speed
#		first time in my life sing trig for something lmaooooo
		global_position = base + offset *( 0.5 -0.5 * cos(phase))
		
	if pulse:
		timer += delta
		var limit = active if on else inactive
		if timer >= limit:
			timer = 0
			on = not on
			col.set_deferred("disabled", not on)
			sp.modulate.a = 1.0 if on else 0.2
			
		
	
		
		
