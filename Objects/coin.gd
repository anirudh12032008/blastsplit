extends Area2D
var id = ''
var t = 0
@onready var sp = $Sprite2D
func _ready() -> void:
	id = "%d/%s" % [GS.rm, name]
	if GS.coins.has(id):
		queue_free()
		return
	body_entered.connect(_hit)
	
	


func _hit(body: Node2D):
	if body.name != "Player" or GS.pending.has(id):
		return
	GS.pending.append(id)
	GS.play_audio("coin")
	set_deferred("monitoring", false)
	hide()
	



func _process(delta: float) -> void:
	t += delta
	sp.position.y = sin(t *4)*1.5
