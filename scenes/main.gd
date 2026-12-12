extends Node
var solaris_scene=load("res://scenes/overworld_sprite.tscn")
var bob_scene=load("res://bob.tscn")
@onready var bob=bob_scene.instantiate()
@onready var solaris=solaris_scene.instantiate()
var follow=true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_child(solaris)
	add_child(bob)
	solaris.z_index=bob.z_index+10
	bob.position=Vector2(0,250)
	solaris.position=Vector2(100,300)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if follow:
		if abs(bob.position.x-solaris.position.x)<300:
			bob.velocity=0
		else:
			bob.velocity=solaris.velocity
