extends dialoguehelper
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func special_action():
	if speaker.position.x>1200:
		speaker.velocity=-1
	else:
		speaker.velocity=0
