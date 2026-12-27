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



func _ready() -> void:
	levelsPop.visible = false
	helpPop.visible = false
	settingsPop = false
	curr_rooml.text = "Current Room: %d" % (GS.rm + 1)
	sfxT.button_pressed = GS.sfx
	musicT.button_pressed = GS.music
	play.pressed.connect(_play)
	help.pressed.connect(_help)
	settings.pressed.connect(_settings)
	levels_btn.pressed.connect(_levels)
	closeL.pressed.connect(func(): levelsPop.visible = false)
	closeH.pressed.connect(func(): helpPop.visible = false)
	closeS.pressed.connnect(func(): settingsPop.visible = false)
	sfxT.toggled.connect(_sfx)
	musicT.toggled.connect(_music)
	

	
	






func _play():
	pass
func _help():
	pass
func _levels():
	pass
func _settings():
	pass
func _sfx():
	pass
func _music():
	pass
