extends CanvasLayer
var credits1=load("res://art/credits1.PNG")
var credits2=load("res://art/credits2.PNG")
var credits3=load("res://art/credits3.PNG")
var credits4=load("res://art/credits4.PNG")
var credits5=load("res://art/credits5.PNG")
var credits6=load("res://art/credits6.PNG")
var credits7=load("res://art/credits7.PNG")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func show_credits():
	self.show()
	$text.texture=credits1
	await get_tree().create_timer(4.5).timeout
	$text.texture=credits2
	await get_tree().create_timer(5.1).timeout
	$text.texture=credits3
	await get_tree().create_timer(4.4).timeout
	$text.texture=credits4
	await get_tree().create_timer(4.5).timeout
	$text.texture=credits5
	await get_tree().create_timer(4.8).timeout
	$text.texture=credits6
	await get_tree().create_timer(4.9).timeout
	$text.texture=credits7
