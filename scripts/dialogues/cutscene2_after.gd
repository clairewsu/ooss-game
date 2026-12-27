extends dialoguehelper

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func special_action():
	speaker.scale.x=abs(speaker.scale.x)
	speaker.get_parent().follow=false
	if other.position.x>450:
		other.velocity=-1
	else:
		other.velocity=0
		speaker.get_parent().spawn_wall()
