extends dialoguehelper
var edenbody=load("res://art/overworld sprites/eden/eden_body2.PNG")
var edenfrontarm=load("res://art/overworld sprites/eden/eden_frontarm2.PNG")
var edenfronthand=load("res://art/overworld sprites/eden/eden_fronthand2.PNG")
var edenbackarm=load("res://art/overworld sprites/eden/eden_backarm2.PNG")
var edenbackhand=load("res://art/overworld sprites/eden/eden_backhand2.PNG")
var edenbackpack=load("res://art/overworld sprites/eden/eden_backpack.PNG")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func special_action():
	other.get_node("body").texture=edenbody
	other.get_node("body/frontarm").texture=edenfrontarm
	other.get_node("body/frontarm/hand").texture=edenfronthand
	other.get_node("body/backarm").texture=edenbackarm
	other.get_node("body/backarm/hand").texture=edenbackhand
	other.get_node("back part").texture=edenbackpack
	other.get_node("head/goggles").show()
	speaker.get_node("head/goggles").hide()
	if speaker.global_position.x>500:
		speaker.global_position.x=500
	speaker.get_parent().get_node("cutscenetrigger/Sprite2D").hide()
	speaker.get_parent().get_node("cutscenetrigger").position=Vector2(1000,1000)
	if speaker.get_tree().get_node_count_in_group("dialogue")==0:
		speaker.disabled="right"
		if other.position.x>100:
			other.velocity=-1
		else:
			other.velocity=0
	else:
		speaker.disabled="left"
