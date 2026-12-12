extends Node2D
var speed=500
var velocity=0
@onready var state_machine = $AnimationTree.get("parameters/playback")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if velocity!=0:
		$body/AnimatedSprite2D.visible=true
		$body/AnimatedSprite2D.play()
		state_machine.travel("run")
		if velocity>0:
			create_tween().tween_property(self,"scale:x",-1,.2)
		else:
			create_tween().tween_property(self,"scale:x",1,.2)
	else:
		$body/AnimatedSprite2D.visible=false
		$body/AnimatedSprite2D.stop()
		state_machine.travel("idle")
	position.x+=velocity*delta
