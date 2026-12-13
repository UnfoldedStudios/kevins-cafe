extends AudioStreamPlayer2D


func _ready():
	stream = preload("uid://gqd12ljti281")
	play()
	volume_db = 10
	
func _on_finished():
	play()
	
