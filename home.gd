extends Control
const MAIN = "res://main.tscn"

@onready var play = $MainMenu/PlayBtn
@onready var levels_btn = $MainMenu/LevelsBtn
@onready var help = $MainMenu/HBoxContainer/HelpBtn
@onready var settings = $MainMenu/HBoxContainer/SettingsBtn
@onready var curr_rooml = $MainMenu/CurrRoom
@onready var levelsPop = $LevelsPopup
@onready var levelsGrid = $LevelsPopup/VBoxContainer/Levels
@onready var closeL = $LevelsPopup/VBoxContainer/CloseL
@onready var helpPop = $HelpPopup
@onready var closeH = $HelpPopup/VBoxContainer/CloseH
@onready var settingsPop = $SettingsPopup
@onready var sfxT = $SettingsPopup/VBoxContainer/SfxToggle
@onready var musicT = $SettingsPopup/VBoxContainer/MusicToggle
@onready var closeS = $SettingsPopup/VBoxContainer/CloseS
@onready var about = $MainMenu/AboutBtn
@onready var closeA = $AboutPopup/VBoxContainer/CloseA
@onready var aboutPop = $AboutPopup
const LOCK = preload("res://assets/lock.png")
const TICK = preload("res://assets/tick.png")

func _ready() -> void:
	levelsPop.visible = false
	helpPop.visible = false
	settingsPop.visible = false
	aboutPop.visible = false
	curr_rooml.text = "Current Room: %d" % (GS.rm + 1)
	sfxT.button_pressed = GS.sfx
	musicT.button_pressed = GS.music
	play.pressed.connect(_play)
	help.pressed.connect(_help)
	settings.pressed.connect(_settings)
	levels_btn.pressed.connect(_levels)
	about.pressed.connect(func(): aboutPop.visible = true)
	closeL.pressed.connect(func(): levelsPop.visible = false)
	closeH.pressed.connect(func(): helpPop.visible = false)
	closeS.pressed.connect(func(): settingsPop.visible = false)
	closeA.pressed.connect(func(): aboutPop.visible = false)
	sfxT.toggled.connect(_sfx)
	musicT.toggled.connect(_music)
	

	
	






func _play():
	get_tree().change_scene_to_file(MAIN)
func _help():
	helpPop.visible = true
func _levels():
	print(GS.unlocked, GS.cleared)
	for c in levelsGrid.get_children():
		c.queue_free()
	for i in range(1, GS.total + 1):
		var btn = Button.new()
		btn.custom_minimum_size = Vector2(44, 34)
		btn.text = "%d" % i
		var isopen = i <= GS.unlocked
		
		var isclear = GS.cleared.has(i)
		if not isopen:
			btn.disabled = true
			btn.modulate = Color(0.55,0.55,0.55,1)
			var texL = TextureRect.new()
#			this is full lmaoo doing it in inspector is soo easy but here in code its pretty tuffff
			texL.texture = LOCK
			texL.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			texL.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			texL.mouse_filter = Control.MOUSE_FILTER_IGNORE
			texL.set_anchors_preset(Control.PRESET_FULL_RECT)
			texL.offset_left = 4
			texL.offset_bottom= -4
			texL.offset_right= -4
			texL.offset_top = 4
			btn.add_child(texL)
			print("added not open level")
			
		else:
			btn.pressed.connect(_select.bind(i))
			if isclear:
				var texC = TextureRect.new()
				texC.texture = TICK
				texC.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
				texC.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
				texC.mouse_filter = Control.MOUSE_FILTER_IGNORE
				texC.set_anchors_preset(PRESET_BOTTOM_RIGHT)
				texC.size = Vector2(12,12)
				texC.anchor_left = 1.0
				texC.anchor_top = 1.0
				texC.anchor_right = 1.0
				texC.anchor_bottom = 1.0
				texC.offset_left = -14
				texC.offset_top = -14
				texC.offset_right = -2
				texC.offset_bottom = -2
				btn.add_child(texC)
		levelsGrid.add_child(btn)
	levelsPop.visible = true
	
func _settings() :
	settingsPop.visible = true
func _sfx(on: bool) -> void:
	GS.sfx = on
	GS.apply()
	if on:
		GS.play_audio("click", 0.0)
	GS.save_cfg()
func _music(on: bool) -> void:
	GS.music = on
	GS.apply()
	GS.save_cfg()
	
func _select(i: int):
	GS.rm = i - 1
	GS.save_cfg()
	get_tree().change_scene_to_file(MAIN)
