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
var cutscenes=[]
var data:Resource
var cutscene_data:Resource
var current_convo=6
var buffer=false
var usedup=false
signal success


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AudioStreamPlayer2D.play()
	for file_name in ResourceLoader.list_directory("res://resources/dialogue/"):
		if file_name.ends_with(".tres"):
			var file = ResourceLoader.load("res://resources/dialogue/" + file_name)
			dialogues.append(file)
	for file_name in ResourceLoader.list_directory("res://resources/cutscenes/"):
		if file_name.ends_with(".tres"):
			var file = ResourceLoader.load("res://resources/cutscenes/" + file_name)
			cutscenes.append(file)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if current_convo>0:
		change_y(solaris)
		change_y(eden)
		change_y(bob)
	if follow:
		if abs(bob.global_position.x-solaris.global_position.x)<300:
			bob.velocity=0
		else:
			if bob.global_position.x-solaris.global_position.x>0:
				bob.velocity=-1
			else:
				bob.velocity=1
	if data!=null:
		data.special_action()
	if current_convo==5:
		load_convo(3,eden)
			
func change_y(guy):
	guy.global_position.y=$bridge/Path2D.to_global($bridge/Path2D.curve.sample_baked($bridge/Path2D.curve.get_closest_offset(guy.global_position))).y-104
	if guy==bob:
		guy.global_position.y-=25


func _on_leftlimit_area_entered(area: Area2D) -> void:
	if typeof(mc)==24:
		if area==mc:
			mc.disabled="left"
			mc.speak(mc.fallingoffdialogue,false,1)


func _on_leftlimit_area_exited(area: Area2D) -> void:
	if typeof(mc)==24:
		if area==mc:
			mc.disabled="nothing"


func _on_rightlimit_area_entered(area: Area2D) -> void:
	if typeof(mc)==24:
		if area==mc:
			mc.disabled="right"
			mc.speak("It's blocked off by debris.",false,1)


func _on_rightlimit_area_exited(area: Area2D) -> void:
	if typeof(mc)==24:
		if area==mc:
			mc.disabled="nothing"
		
func interaction(area):
	if not buffer:
		match current_convo:
			0:
				if get_tree().get_node_count_in_group("dialogue")==0:
					if eden.global_position.y>800:
						eden.queue_free()
						load_cutscene(0,"none")
						current_convo=-1
					else:
						eden.velocity=-1
						eden.global_position.y+=200*get_process_delta_time()
			1:
				if area==$leftlimit:
					load_convo(1,"none")
			2:
				if area==$cutscenetrigger:
					eden.hover=false
					eden.disabled="nothing"
					load_cutscene(2,bob)
					current_convo=1
			3:
				$tutorial.hide()
				load_cutscene(3,eden)
				$cutscenetrigger.global_position.x=1350
			4:
				if (typeof(mc)==24 and mc==solaris) or (typeof(mc)==4 and $cutscene.visible==false):
					load_convo(2,"none")
				if area==$cutscenetrigger:
					$tutorial.hide()
					load_cutscene(4,solaris)

func load_dialogue(name):
	var path=str("res://resources/dialogue/"+name) #which includes the .tres part
	var the=load(path)
	if the in dialogues:
		if not the.override and get_tree().get_node_count_in_group("dialogue")!=0:
			return "fail"
		data=the
		match data.speaker_name:
			0:
				data.speaker=solaris
				data.other=eden
			1:
				data.speaker=eden
				data.other=solaris
		data.bob=bob
		data.speaker.speak(data.text,data.override,data.delay)
		success.emit()
		dialogues.erase(the)
	else:
		return "fail"
		
func load_convo(num,newmc):
	buffer=true
	var dialogue_queue=[]
	for file_name in ResourceLoader.list_directory("res://resources/dialogue/"):
		if file_name.contains(str("convo"+str(num)+"_")):
			dialogue_queue.append(file_name)
	dialogue_queue.sort()
	for i in dialogue_queue:
		if not load_dialogue(i)=="fail":
			if typeof(mc)==24:
				mc.velocity=0
			mc="none"
	eden.velocity=0
	solaris.velocity=0
	if get_tree().get_node_count_in_group("dialogue")==0:
		change_mc(newmc)
		current_convo-=1
	await get_tree().create_timer(.2).timeout
	buffer=false
	
func load_cutscene(num,newmc):
	var path=str("res://resources/cutscenes/cutscene"+str(num)+".tres")
	var the=load(path)
	if the in cutscenes:
		if typeof(mc)==24:
			mc.velocity=0
		mc="none"
		$cutscene.show()
		solaris.visible=false
		eden.visible=false
		bob.visible=false
		cutscene_data=the
		for i in cutscene_data.steps:
			$cutscene.queue_text(i.speaker,i.text,i.leftsprite,i.rightsprite,i.bg)
		$cutscene.done.connect(on_done.bind(num,newmc))
		$cutscene.change_state($cutscene.state.ready)
		cutscenes.erase(the)

func change_mc(new):
	if typeof(new)==24:
		if new!=bob:
			eden.interact.disconnect(interaction)
			solaris.interact.disconnect(interaction)
		mc=new
		mc.interact.connect(interaction)
		mc.get_node("Camera2D").global_position.y=325
		mc.get_node("Camera2D").make_current()
		
func on_done(num,newmc):
	$cutscene.hide()
	$cutscene.done.disconnect(on_done)
	if current_convo>0:
		solaris.visible=true
		eden.visible=true
		bob.visible=true
	var after_path=str("cutscene"+str(num)+"_after.tres")
	if ResourceLoader.exists(str("res://resources/dialogue/"+after_path)):
		load_dialogue(after_path)
	change_mc(newmc)

func spawn_wall():
	if not usedup:
		$cutscenetrigger/Sprite2D.global_position.x=400
		$cutscenetrigger/Sprite2D.show()
		await get_tree().create_timer(.1).timeout
		$cutscenetrigger/Sprite2D.hide()
		await get_tree().create_timer(.1).timeout
		$cutscenetrigger/Sprite2D.show()
		usedup=true


func _on_settingsclose_pressed() -> void:
	$settings/AudioStreamPlayer.play()
	$settings.hide()
	$title/start.show()
	$title/settings.show()
	if $cutscene.current_state==$cutscene.state.hidden:
		$cutscene.unhide()


func _on_start_pressed() -> void:
	$settings/AudioStreamPlayer.play()
	$title/start.disabled=true
	$title/settings.disabled=true
	get_tree().create_tween().tween_property($title,"modulate:a",0,.5)
	add_child(solaris)
	add_child(bob)
	add_child(eden)
	solaris.scale*=.5
	eden.scale*=.5
	eden.scale.x*=-1
	bob.scale*=.5
	bob.xscale=.5
	solaris.z_index=bob.z_index+10
	eden.z_index=bob.z_index+11
	bob.position=Vector2(2050,375)
	solaris.position=Vector2(2000,425)
	eden.position=Vector2(200,425)
	eden.get_node("AnimationPlayer").play("kneel")
	$Camera2D.global_position.y=325
	get_tree().create_tween().tween_property($Camera2D,"zoom",Vector2(1,1),1)
	await get_tree().create_timer(1).timeout
	get_tree().create_tween().tween_property($Camera2D,"limit_left",-100,1)
	$bg_cloud.ignore_camera_scroll=false
	$bg_buildingsback.ignore_camera_scroll=false
	$bg_buildingsfront.ignore_camera_scroll=false
	await get_tree().create_timer(.1).timeout
	eden.get_node("AnimationPlayer").play("get_up")
	await get_tree().create_timer(1).timeout
	eden.get_node("AnimationTree").active=true
	current_convo=5


func _on_settings_pressed() -> void:
	$settings/AudioStreamPlayer.play()
	$settings.show()
	$title/start.hide()
	$title/settings.hide()
