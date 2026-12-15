extends Node2D
class_name guy
var speed=500
var velocity=0
@onready var state_machine = $AnimationTree.get("parameters/playback")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Camera2D.global_position.y=325
	velocity=0
	if Input.is_action_pressed("left"):
		scale.x=abs(scale.x)
		velocity-=1
	if Input.is_action_pressed("right"):
		scale.x=-abs(scale.x)
		velocity+=1
	if velocity!=0:
		velocity*=speed
		state_machine.travel("run")
	else:
		state_machine.travel("idle")
	global_position.x+=velocity*delta
	
