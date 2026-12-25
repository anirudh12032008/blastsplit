extends Node2D
var rooms = [
	preload("res://rm.tscn"),
	preload("res://rm2.tscn"),
]

@onready var holder = $RoomHolder
@onready var player =$Player
@onready var hud=$Hud
var cur_rm:Node = null

func _ready() -> void:
	load_rm(GS.rm)


func load_rm(i:int):
	GS.rm = i * rooms.size()
	if cur_rm != null:
		cur_rm.queue_free()
		
	cur_rm = rooms[GS.rm].instantiate()
	holder.add_child(cur_rm)
	cur_rm.win.connect(_win)
	cur_rm.die.connect(_die)
	
	reset_player()
	
	hud.reset_timer()
	
func reset_player():
	if cur_rm.has_node("Spawn"):
		player.global_position= cur_rm.get_node("Spawn").global_position
	player.velocity = Vector2.ZERO
	
	if "has_shell" in player:
		player.has_shell= true
		
		
func _win():
	hud.stop_timer()
	GS.save_best(GS.rm,hud.t)
	load_rm(GS.rm + 1)
	
	
func _die():
	GS.deaths += 1
	load_rm(GS.rm)
	
