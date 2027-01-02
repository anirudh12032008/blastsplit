extends CanvasLayer
const star = preload("res://assets/star.png")
const empty = preload("res://assets/star2.png")
func open(got:int):
	for i in 3:
		%stars.get_child(i).texture = star if i < got else empty
	show()
	get_tree().paused = true
	$AnimationPlayer.play("RESET")
	$AnimationPlayer.advance(0)
	$AnimationPlayer.play("star%d" %got)
