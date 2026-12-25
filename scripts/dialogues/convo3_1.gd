extends dialoguehelper
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func special_action():
	if speaker.get_tree().get_node_count_in_group("dialogue")==0:
		speaker.get_parent().get_node("tutorial").show()
		speaker.get_parent().get_node("cutscenetrigger").global_position.x=200
