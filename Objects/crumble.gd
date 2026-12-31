extends StaticBody2D
@export var break_d = 0.45
@export var respwan_d = 2.5
@export var shake = 1.5
var armed = false
var broken = false
var base = Vector2.ZERO
@onready var sp = $Sprite2D
@onready var col = $CollisionShape2D
@onready var zone = $zone


func _ready() -> void:
	base = global_position
	zone.body_entered.connect(_hit)
	
func _hit(body: Node2D)->void:
	if armed or broken or body.name != "Player":
		return
	armed = true
	await get_tree().create_timer(break_d, false).timeout
	if not is_inside_tree():return
	broken = true
	armed = false
	col.set_deferred("disabled", true)
	zone.monitoring = false
	sp.modulate.a = 0.25
	await get_tree().create_timer(respwan_d, false).timeout
	if not is_inside_tree():return
	col.set_deferred("disabled", false)	
	sp.modulate.a = 1
	zone.monitoring = true
	broken = false
	
func _process(delta: float) -> void:
	if armed and not broken:
		sp.position = Vector2(randf_range(-shake, shake), randf_range(-shake, shake))
	else:
		sp.position = Vector2.ZERO
		
		
func _exit_tree() -> void:
	global_position = base
