extends Node

const SAVE = "user://save.cfg"
var rm = 0
var best = {}
var deaths = 0
var coins = []
var pending = []
var bank = 0
var stars = {}
const FIRST = [8, 11, 15]
const REPLAY = [2,3,5]
var rooms = [
"res://Rooms/r1.tscn",
	"res://Rooms/r2.tscn",
	"res://Rooms/r3.tscn",
	"res://Rooms/r4.tscn",
	"res://Rooms/r5.tscn",
	"res://Rooms/r6.tscn"
]
var total = rooms.size()
var unlocked = 1
var cleared = []
var sfx = true
var music = true
var mPlayer: AudioStreamPlayer
var sfxPlayers: Array[AudioStreamPlayer] = []

var sfxs = {
	"shoot": "res://assets/audio/shoot.mp3",
	"crate": "res://assets/audio/crate.mp3",
	"bounce": "res://assets/audio/bounce.mp3",
	"die": "res://assets/audio/die.mp3",
	"win": "res://assets/audio/win.mp3",
	"click": "res://assets/audio/click.mp3",
	"coin": "res://assets/audio/coin.mp3"
}
const MUSICFILE = "res://assets/audio/bgm.mp3"

func _setup():
	mPlayer = AudioStreamPlayer.new()
	mPlayer.bus = &"Music"
	mPlayer.volume_db= -10
	add_child(mPlayer)
	for i in range(6):
		var p =AudioStreamPlayer.new()
		p.bus= &"SFX"
		add_child(p)
		sfxPlayers.append(p)
	if ResourceLoader.exists(MUSICFILE):
		var stream = load(MUSICFILE)
		if stream is AudioStreamWAV or stream is AudioStreamOggVorbis or stream is AudioStreamMP3:
			mPlayer.stream = stream
			mPlayer.play()
	apply()

func apply():
	var sfxi = AudioServer.get_bus_index("SFX")
	var musici = AudioServer.get_bus_index("Music")
	print("SFX idx:", sfxi, " Music idx:", musici, " music:", music)
	if sfxi != -1:
		AudioServer.set_bus_mute(sfxi, not sfx)
	if musici != -1:
		AudioServer.set_bus_mute(musici, not music)
func play_audio(key: String,j=0.06,off=0):
	if not sfx:
		return
	var path: String = sfxs.get(key, "")
	if path.is_empty() or not ResourceLoader.exists(path):
		return
	for p in sfxPlayers:
		if not p.playing:
			p.stream = load(path)
			p.pitch_scale=randf_range(1.0-j,1+j)
			p.volume_db = off
			p.play()
			return
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	load_cfg()
	_setup()
	
func save_best(i: int, t:float):
	if not best.has(i) or t<best[i]:
		best[i] =t
		save_cfg()
		
		
func add_death()-> void:
	deaths += 1
	save_cfg()

func pay(s: int, first: bool):
	bank+= FIRST[s-1] if first else REPLAY[s-1]
func save_stars(i:int, s: int):
	stars[i] = max(s, stars.get(i, 0))
	
	

func save_cfg():
	var c = ConfigFile.new()
	c.set_value("run","best",best)
	c.set_value("run", "deaths", deaths)
	c.set_value("progress", "rm", rm)
	c.set_value("progress", "unlocked_room", unlocked)
	c.set_value("progress", "cleared_rooms", cleared)
	c.set_value("settings", "sfx_enabled", sfx)
	c.set_value("settings", "music_enabled", music)
	c.set_value("progress", "coins", coins)
	c.set_value("progress", "bank", bank)
	c.set_value("run", "stars", stars)
	
	c.save(SAVE)
	
func load_cfg():
	var c = ConfigFile.new()
	if c.load(SAVE)==OK:
		best = c.get_value("run", "best", {})
		stars = c.get_value("run", "stars", {})
		deaths = int(c.get_value("run", "deaths", 0))
		rm = int(c.get_value("progress", "rm", 0))
		unlocked = c.get_value("progress", "unlocked_room", 1)
		var saved_cleared = c.get_value("progress", "cleared_rooms", [])
		sfx = c.get_value("settings", "sfx_enabled", true)
		music = c.get_value("settings", "music_enabled", true)
		coins = c.get_value("progress", "coins", [])
		bank = int(c.get_value("progress", "bank", coins.size()))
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
			
		
func bank_coins():
	for id in pending:
		if not coins.has(id):
			coins.append(id)
			bank += 1
	pending.clear()
	
		
		
	
