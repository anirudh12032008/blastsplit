extends Node

const SAVE = "user://save.cfg"
var rm = 0
var best = {}
var deaths = 0

var total = 4
var unlocked = 1
var cleared = []
var sfx = true
var music = true
var mPlayer: AudioStreamPlayer
var sfxPlayers: Array[AudioStreamPlayer] = []

var sfxs = {
	"shoot": "res://assets/audio/shoot.mp3",
	"crate": "res://assets/audio/crate.mp3",
	"bounce": "res://assets/audio/bounce.mp3"
}


func _ready() -> void:
	load_cfg()
	
func save_best(i: int, t:float):
	if not best.has(i) or t<best[i]:
		best[i] =t
		save_cfg()
		
		
func add_death()-> void:
	deaths += 1
	save_cfg()
	

func save_cfg():
	var c = ConfigFile.new()
	c.set_value("run","best",best)
	c.set_value("run", "deaths", deaths)
	c.set_value("progress", "rm", rm)
	c.set_value("progress", "unlocked_room", unlocked)
	c.set_value("progress", "cleared_rooms", cleared)
	c.set_value("settings", "sfx_enabled", sfx)
	c.set_value("settings", "music_enabled", music)
	
	c.save(SAVE)
	
func load_cfg():
	var c = ConfigFile.new()
	if c.load(SAVE)==OK:
		best = c.get_value("run", "best", {})
		deaths = int(c.get_value("run", "deaths", 0))
		rm = int(c.get_value("progress", "rm", 0))
		unlocked = c.get_value("progress", "unlocked_room", 1)
		var saved_cleared = c.get_value("progress", "cleared_rooms", [])
		sfx = c.get_value("settings", "sfx_enabled", true)
		music = c.get_value("settings", "music_enabled", true)
		cleared.clear()
		for r in saved_cleared:
			cleared.append(int(r))
	unlocked = clampi(unlocked, 1, total)
	rm = clampi(rm, 0, total-1)
		
		
		

func mark_cleared(idx: int):
	var room = idx + 1
	if not cleared.has(room):
		cleared.append(room)
	if room < total:
		var next = room + 1
		if next > unlocked:
			unlocked = next
		rm = next -1
	else:
		rm = idx
	save_cfg()
	
func set_room(room: int)-> void:
		room = clampi(room, 1, total)	
		if room <= unlocked:
			rm = room -1
			save_cfg()
			
		
		
		
	
