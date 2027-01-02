extends Node2D


@onready var holder = $RoomHolder
@onready var player =$Player
@onready var hud=$Hud
@onready var dfx = $Deathfx
@onready var rpt = $Rptimer
var cur_rm:Node = null
var busy = false
func _ready() -> void:
	load_rm(GS.rm)


func load_rm(i:int):
	busy = true
	GS.rm = i % GS.total
	if cur_rm != null:
		if cur_rm.win.is_connected(_win):
			cur_rm.win.disconnect(_win)
		if cur_rm.die.is_connected(_die):
			cur_rm.die.disconnect(_die)
		cur_rm.process_mode = Node.PROCESS_MODE_DISABLED
		holder.remove_child(cur_rm)
		cur_rm.queue_free()
		cur_rm = null
	
	GS.pending.clear()
	cur_rm = load(GS.rooms[GS.rm]).instantiate()
	holder.add_child(cur_rm)
	cur_rm.win.connect(_win)
	cur_rm.die.connect(_die)
	
	reset_player()
	hud.show()
	hud.reset_timer()
	await get_tree().physics_frame
	await get_tree().physics_frame
	busy = false
	
func reset_player():
	if cur_rm.has_node("Spawn"):
		player.global_position= cur_rm.get_node("Spawn").global_position
	player.velocity = Vector2.ZERO
	player.bb = 0
	player.jb = 0
	player.trail.restart()
	if "shells" in player and "max_shells" in player:
		player.shells = player.max_shells
	
	if "has_shell" in player:
		player.has_shell= true
		
var old = 0
@onready var complete = $LevelComplete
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
	var got = cur_rm.stars_for(hud.t)
	GS.save_stars(f, got)
	#print("stars: ", got, "Bank: ", GS.bank)
	GS.pay(got, not GS.cleared.has(f+1))
	print("stars: ", got, "Bank: ", GS.bank)

	GS.bank_coins()
	GS.mark_cleared(f)
	old = f
	hud.hide()
	complete.open(got)
	
func _next():
	complete.hide()
	get_tree().paused = false
	if old < GS.total - 1:
		load_rm(old + 1)
	else:
		get_tree().change_scene_to_file("res://home.tscn")
#	if f < GS.total -1:
#		print(GS.rm, GS.total, "if")
##	idk why this is not working its giving a error so i am using something else claude told me this
#
#	#load_rm(GS.rm + 1)
#		call_deferred("load_rm",f+1 )
#	else:
#		print(GS.rm, GS.total, "else")
#		get_tree().call_deferred("change_scene_to_file", "res://home.tscn")
	
	
func _die():
	if busy: return
	busy = true
	GS.play_audio("die", 0)
	GS.add_death()
	get_tree().call_group("camera", "shake", 5)

	#load_rm(GS.rm)
	#call_deferred("load_rm", GS.rm)
	hud.stop_timer()
	dfx.global_position= player.global_position
	dfx.restart()
	player.hide()
	player.set_deferred("process_mode", Node.PROCESS_MODE_DISABLED)
	rpt.start()
	
	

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
	


func _on_rptimer_timeout() -> void:
	 # Replace with function body.
	load_rm(GS.rm)
	player.show()
	player.process_mode = Node.PROCESS_MODE_INHERIT
