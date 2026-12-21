extends dialoguehelper


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func special_action():
	if speaker.position.x<800:
		speaker.velocity=1
	else:
		speaker.velocity=0
