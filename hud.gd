extends CanvasLayer

@onready var tl = $Timer
@onready var il = $Info
@onready var bl = $Best

var t = 0
var run = true

func _process(delta: float) -> void:
	if run :
		t += delta
	tl.text ="%.2fs" % t
	il.text = "RM %d D:%d" % [GS.rm+1,GS.deaths]
	if GS.best.has(GS.rm):
		bl.text= "BEST %.2fs" %GS.best[GS.rm]
	else:
		bl.text = "BEST --"


func reset_timer():
	t = 0
	run = true

func stop_timer():
	run = false
	
