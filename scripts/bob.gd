extends Area2D
var speed=500
var velocity=0
var xscale
var disabled
var cursor=load("res://art/bob_cursor.PNG")
@onready var state_machine = $AnimationTree.get("parameters/playback")
var dialogue_scene=load("res://scenes/bob_dialogue.tscn")
signal interact

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if typeof(get_parent().mc)==24 and get_parent().mc==self:
		Input.set_custom_mouse_cursor(cursor)
		$Camera2D.global_position.y=325
		velocity=0
		if Input.is_action_pressed("left") and global_position.x>500:
			velocity-=1
		speak("DIRECTIVE: Restrain human by clicking him",false)
	else:
		Input.set_custom_mouse_cursor(null)
	if velocity!=0:
		velocity*=speed
		if not $AudioStreamPlayer.playing:
			$AudioStreamPlayer.play()
		$body/AnimatedSprite2D.visible=true
		$body/AnimatedSprite2D.play()
		state_machine.travel("run")
		if velocity>0:
			create_tween().tween_property(self,"scale:x",-abs(xscale),.2)
		else:
			create_tween().tween_property(self,"scale:x",abs(xscale),.2)
	else:
		$AudioStreamPlayer.stop()
		$body/AnimatedSprite2D.visible=false
		$body/AnimatedSprite2D.stop()
		state_machine.travel("idle")
	global_position.x+=velocity*delta
	
func speak(text:String,override:bool,delay=0):
	if override:
		for i in get_tree().get_nodes_in_group("dialogue"):
			i.queue_free()
	elif get_tree().get_node_count_in_group("dialogue")!=0:
		return
	var dialogue=dialogue_scene.instantiate()
	dialogue.position.y-=100
	add_child(dialogue)
	dialogue.words=text
	dialogue.delay=delay
