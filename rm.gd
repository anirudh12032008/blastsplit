##extends Node2D
##signal win
##signal die
##
##
##
##@onready var spawn = $Spawn
##@onready var goal = $Objects/Goal
##@onready var spike = $Objects/Spike
##
##
##func _ready() -> void:
##	goal.body_entered.connect(_win)
##	spike.body_entered.connect(_die)
##	
##
###func _win(b):
###	if b.name == "Player":
###		win.emit()
###		
###func _die(b):
###	if b.name == "Player":
###		die.emit()
##	
##var triggered = false
##
##func _win(b):
##	if triggered or b.name != "Player":
##		return
##	triggered = true
##	goal.set_deferred("monitoring", false)
##	win.emit()
##
###func _die(b):
###	if triggered or b.name != "Player":
###		return
###	triggered = true
###	spike.set_deferred("monitoring", false)
###	die.emit()
##
###func _die(b):
###	print("RM _die called by ", b.name, " on ", get_path())
###	if b.name == "Player":
###		die.emit()
##
##
##func _die(b):
##	print("RM _die called by ", b.name, " on ", get_path())
##
##	if b.name == "Player":
##		spike.set_deferred("monitoring", false)
##		die.emit()
###var done := false
###
###
###func _win(b: Node2D) -> void:
###	if done or b.name != "Player":
###		return
###	done = true
###	goal.set_deferred("monitoring", false)
###	spike.set_deferred("monitoring", false)
###	win.emit()
###
###func _die(b: Node2D) -> void:
###	if done or b.name != "Player":
###		return
###	done = true
###	print("RM _die called by ", b.name, " on ", get_path())
###
###	goal.set_deferred("monitoring", false)
###	spike.set_deferred("monitoring", false)
###	die.emit()
#extends Node2D
#
#signal win
#signal die
#
#@onready var spawn = $Spawn
#@onready var goal = $Objects/Goal
#@onready var spike = $Objects/Spike
#
#var done := false
#
#func _ready() -> void:
#	done = false
#	goal.set_deferred("monitoring", true)
#	spike.set_deferred("monitoring", true)
#	goal.body_entered.connect(_win)
#	spike.body_entered.connect(_die)
#
#func _win(b: Node2D) -> void:
#	if done or b.name != "Player":
#		return
#	done = true
#	goal.set_deferred("monitoring", false)
#	spike.set_deferred("monitoring", false)
#	win.emit()
#
#func _die(b: Node2D) -> void:
#	if done or b.name != "Player":
#		return
#	done = true
#	goal.set_deferred("monitoring", false)
#	spike.set_deferred("monitoring", false)
#	die.emit()
extends Node2D
signal win
signal die
@export var twostar = 20
@export var threestar = 12

@onready var spawn = $Spawn
@onready var goal = $Objects/Goal

func _ready() -> void:
	goal.body_entered.connect(_win)
	for s in get_tree().get_nodes_in_group("Spikes"):
		if is_ancestor_of(s):
			s.body_entered.connect(_die)

func _win(b):
	if b.name == "Player":
		win.emit()
	

func _die(b):
	if b.name == "Player":
		die.emit()



func stars_for(t: float):
	if t <= threestar:
		return 3
	if t <= twostar:
		return 2
	return 1
