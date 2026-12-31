extends Area2D

@onready var cd = $Cd
@onready var sp = $Sprite2D
@onready var col = $CollisionShape2D
var on = true
@export var sp_time = 2
@export var move_off = Vector2.ZERO
@export var move_s = 2


var t = 0
var base = Vector2.ZERO
func _ready() -> void:
	base = global_position
	
	body_entered.connect(_hit)



func _physics_process(delta: float) -> void:
	if move_off != Vector2.ZERO:
		t += delta * move_s
		global_position = base + move_off + sin(t)
	
func _hit(b):
	if not on  or b.name != "Player":
		return
	if "shells" in b:
		b.shells = b.max_shells
		b.has_shell = true
	on = false
	col.set_deferred("disabled",true)
	sp.modulate.a = 0.25
	await get_tree().create_timer(sp_time, false).timeout
	if not is_inside_tree():
		return
	on = true
	col.set_deferred("disabled", false)
	sp.modulate.a = 1


func _back():
	on = true
	sp.visible = true
	col.set_deferred("disabled", false)
