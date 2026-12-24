extends Node

const SAVE = "user://save.cfg"
var rm = 0
var best = {}
var deaths = 0



func _ready() -> void:
	load_cfg()
	
func save_best(i: int, t:float):
	if not best.has(i) or t<best[i]:
		best[i] =t
		save_cfg()
		

func save_cfg():
	var c = ConfigFile.new()
	c.set_value("run","best",best)
	c.save(SAVE)
	
func load_cfg():
	var c = ConfigFile.new()
	if c.load(SAVE)==OK:
		best = c.get_value("run", "best", {})
		
		
	
