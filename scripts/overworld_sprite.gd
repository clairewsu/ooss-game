extends Area2D
class_name guy
var speed=500
var velocity=0
@onready var state_machine = $AnimationTree.get("parameters/playback")
var dialogue_scene=load("res://scenes/overworld_dialogue.tscn")
var disabled:String
var fallingoffdialogue:String
signal interact(area)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Camera2D.global_position.y=325
	if typeof(get_parent().mc)==24 and get_parent().mc==self:
		velocity=0
		if Input.is_action_pressed("left") and not disabled=="left":
			velocity-=1
		if Input.is_action_pressed("right") and not disabled=="right":
			velocity+=1
	if velocity!=0:
		if not $AudioStreamPlayer.playing:
			$AudioStreamPlayer.play()
		velocity*=speed
		state_machine.travel("run")
		if velocity<0:
			scale.x=abs(scale.x)
		if velocity>0:
			scale.x=-abs(scale.x)
	else:
		$AudioStreamPlayer.stop()
		state_machine.travel("idle")
	global_position.x+=velocity*delta
	for area in $interactionarea.get_overlapping_areas():
		interact.emit(area)
	
func speak(text:String,override:bool,delay=null):
	if override:
		for i in get_tree().get_nodes_in_group("dialogue"):
			i.queue_free()
	elif get_tree().get_node_count_in_group("dialogue")!=0:
		return
	var dialogue=dialogue_scene.instantiate()
	dialogue.words=text
	dialogue.position.y-=70
	dialogue.delay=delay
	add_child(dialogue)
