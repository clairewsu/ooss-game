extends guy
var hover=false

func _init():
	fallingoffdialogue="It seems like it's pretty far down... jumping should be a last resort."

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and get_parent().current_convo==2 and hover:
		get_parent().load_cutscene(1,get_parent().solaris)
		get_parent().current_convo=1


func _on_interactionarea_mouse_entered() -> void:
	hover=true


func _on_interactionarea_mouse_exited() -> void:
	hover=false
