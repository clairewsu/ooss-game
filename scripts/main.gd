extends Node
var solaris_scene=load("res://scenes/solaris.tscn")
var eden_scene=load("res://scenes/eden.tscn")
var bob_scene=load("res://scenes/bob.tscn")
@onready var bob=bob_scene.instantiate()
@onready var solaris=solaris_scene.instantiate()
@onready var eden=eden_scene.instantiate()
var follow=true
var mc
var dialogues=[]
var data:Resource
var success=false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_child(solaris)
	add_child(bob)
	add_child(eden)
	solaris.scale*=.5
	eden.scale*=.5
	bob.scale*=.5
	bob.xscale=.5
	solaris.z_index=bob.z_index+10
	eden.z_index=bob.z_index+11
	bob.position=Vector2(0,375)
	solaris.position=Vector2(300,425)
	eden.position=Vector2(500,425)
	solaris.interact.connect(interaction)
	for file_name in ResourceLoader.list_directory("res://resources/dialogue/"):
		if file_name.ends_with(".tres"):
			var file = ResourceLoader.load("res://resources/dialogue/" + file_name)
			dialogues.append(file)
	mc=eden
	mc.get_node("Camera2D").make_current()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	change_y(mc)
	if follow:
		if abs(bob.position.x-solaris.position.x)<300:
			bob.velocity=0
		else:
			bob.velocity=solaris.velocity
		change_y(bob)
	if data!=null:
		data.special_action()
			
func change_y(guy):
	guy.global_position.y=$bridge/Path2D.to_global($bridge/Path2D.curve.sample_baked($bridge/Path2D.curve.get_closest_offset(guy.global_position))).y-104
	if guy==bob:
		guy.global_position.y-=25


func _on_leftlimit_area_entered(area: Area2D) -> void:
	if area==mc:
		mc.disabled="left"
		mc.speak(mc.fallingoffdialogue,false,1)


func _on_leftlimit_area_exited(area: Area2D) -> void:
	if area==mc:
		mc.disabled="nothing"


func _on_rightlimit_area_entered(area: Area2D) -> void:
	if area==mc:
		mc.disabled="right"
		mc.speak("It's blocked off by debris.",false,1)


func _on_rightlimit_area_exited(area: Area2D) -> void:
	if area==mc:
		mc.disabled="nothing"
		
func interaction():
	success=false
	if dialogues.size()>0:
		load_dialogue("test")
	
func load_dialogue(name):
	var path=str("res://resources/dialogue/"+name+".tres")
	var the=load(path)
	if the in dialogues:
		if not the.override and get_tree().get_node_count_in_group("dialogue")!=0:
			return
		data=the
		match data.speaker_name:
			0:
				data.speaker=solaris
			1:
				data.speaker=eden
		data.speaker.speak(data.text,data.override,data.delay)
		dialogues.erase(the)
		success=true
