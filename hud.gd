extends CanvasLayer

@onready var tl = $MarginContainer/HBoxContainer/Timer
@onready var sl = $MarginContainer/HBoxContainer/Shells
@onready var bl = $MarginContainer/HBoxContainer/Best
@onready var dl = $MarginContainer/HBoxContainer/Deaths
@onready var rl = $MarginContainer/HBoxContainer/Room
@onready var cl = $Coins
var t = 0
var run = true


func _process(delta: float) -> void:
	if run :
		t += delta
	tl.text ="%.1fs" % t
	
	dl.text = "Deaths: %d" % GS.deaths
	rl.text = "Room: %d" % (GS.rm +1)
	var player = get_parent().get_node_or_null("Player")
	
	if player and "shells" in player:
		sl.text = "Shells: %d/%d" % [player.shells, player.max_shells]
	if GS.best.has(GS.rm):
		bl.text= "Best: %.1fs" % GS.best[GS.rm]
	else:
		bl.text = "Best: --"
	cl.text = "Coins: %d" % (GS.coins.size()+ GS.pending.size())


func reset_timer():
	t = 0
	run = true

func stop_timer():
	run = false
	
