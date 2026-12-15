extends Node
var solaris_scene=load("res://scenes/overworld_sprite.tscn")
var bob_scene=load("res://scenes/bob.tscn")
@onready var bob=bob_scene.instantiate()
@onready var solaris=solaris_scene.instantiate()
var follow=true
var mc

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_child(solaris)
	add_child(bob)
	solaris.scale*=.5
	bob.scale*=.5
	bob.xscale=.5
	solaris.z_index=bob.z_index+10
	bob.position=Vector2(0,375)
	solaris.position=Vector2(100,425)
	mc=solaris
	mc.get_node("Camera2D").make_current()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if follow:
		if abs(bob.position.x-solaris.position.x)<300:
			bob.velocity=0
		else:
			bob.velocity=solaris.velocity
