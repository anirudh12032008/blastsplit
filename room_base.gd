extends Node2D
signal win
signal die



@onready var spwan = $Spawn
@onready var goal = $Objects/Goal
@onready var spike = $Objects/Spike


func _ready() -> void:
	goal.body_entered.connect(_win)
	spike.body_entered.connect(_die)
	

func _win(b):
	if b.name == "Player":
		emit_signal("win")
		
func _die(b):
	if b.name == "Player":
		emit_signal("die")
	


	
