extends Node2D
var rooms = [
	preload("res://Rooms/rm3.tscn"),
	preload("res://Rooms/rm2.tscn"),
	preload("res://Rooms/rm3.tscn"),
	preload("res://Rooms/rm4.tscn")
]

@onready var holder = $RoomHolder
@onready var player =$Player
@onready var hud=$Hud
var cur_rm:Node = null
var busy = false
func _ready() -> void:
	load_rm(GS.rm)


func load_rm(i:int):
	busy = true
	GS.rm = i % rooms.size()
	if cur_rm != null:
		if cur_rm.win.is_connected(_win):
			cur_rm.win.disconnect(_win)
		if cur_rm.die.is_connected(_die):
			cur_rm.die.disconnect(_die)
		cur_rm.process_mode = Node.PROCESS_MODE_DISABLED
		holder.remove_child(cur_rm)
		cur_rm.queue_free()
		cur_rm = null
		
	cur_rm = rooms[GS.rm].instantiate()
	holder.add_child(cur_rm)
	cur_rm.win.connect(_win)
	cur_rm.die.connect(_die)
	
	reset_player()
	
	hud.reset_timer()
	await get_tree().physics_frame
	await get_tree().physics_frame
	busy = false
	
func reset_player():
	if cur_rm.has_node("Spawn"):
		player.global_position= cur_rm.get_node("Spawn").global_position
	player.velocity = Vector2.ZERO
	if "shells" in player and "max_shells" in player:
		player.shells = player.max_shells
	
	if "has_shell" in player:
		player.has_shell= true
		
		
func _win():
	if busy:
		return
	busy = true
	var f = GS.rm
	print("Win in room ", f)
	hud.stop_timer()
	GS.play_audio("win", 0)
	if hud.t > 0.0:
		GS.save_best(f,hud.t)
	GS.mark_cleared(f)
	
	if f < rooms.size() -1:
		print(GS.rm, rooms.size(), "if")
#	idk why this is not working its giving a error so i am using something else claude told me this

	#load_rm(GS.rm + 1)
		call_deferred("load_rm",f+1 )
	else:
		print(GS.rm, rooms.size(), "else")
		get_tree().call_deferred("change_scene_to_file", "res://home.tscn")
	
	
func _die():
	if busy: return
	busy = true
	GS.play_audio("die", 0)
	GS.add_death()

	#load_rm(GS.rm)
	call_deferred("load_rm", GS.rm)


#func _is_over_Touch(pos: Vector2)->bool:
#	for btn in get_tree().get_nodes_in_group("Touch"):
#		if btn is TouchScreenButton and btn.is_pressed():
#			return true
#		if btn is TouchScreenButton and btn.visible and btn.shape:
#			var local = btn.to_local(pos)
#			var rect = btn.shape.get_rect()
#			if rect.has_point(local):
#				return true
#	return false
	
