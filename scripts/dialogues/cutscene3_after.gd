extends dialoguehelper

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func special_action():
	other.disabled="left"
	speaker.get_parent().get_node("cutscenetrigger").global_position.x=1200
	speaker.get_parent().current_convo=2
	if speaker.global_position.x<1800:
		speaker.velocity=1
	else:
		speaker.velocity=0
