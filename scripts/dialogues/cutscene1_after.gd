extends dialoguehelper


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func special_action():
	if speaker.get_tree().get_node_count_in_group("dialogue")==0:
		if other.position.x>100:
			other.velocity=-1
		else:
			other.velocity=0
