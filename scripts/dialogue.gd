extends Node2D
var words:String
var text_queue=[]
var delay=null
var next=false
@onready var text=$PanelContainer/RichTextLabel
var tween:Tween
signal done
enum state {ready,reading,finished}
var current_state=state.ready

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if get_parent().scale.x<0:
		scale.x=-1
	else:
		scale.x=1
	text.text=""
	add_to_group("dialogue")
	change_state(state.ready)
	tween=create_tween()
	var final_scale=scale
	scale=Vector2(.1,.1)
	tween.tween_property(self,"scale",final_scale,.2)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_parent().scale.x<0:
		scale.x=-1
	else:
		scale.x=1
	match current_state:
		state.ready:
			show_text()
		#state.finished:
		#	if $AudioStreamPlayer2D.playing:
		#		$AudioStreamPlayer2D.stop()
	
func _unhandled_input(event):
	match current_state:
		state.reading:
			#if not $AudioStreamPlayer2D.playing:
				#$AudioStreamPlayer2D.play()
			pass
		state.finished:
			if (event is InputEventKey and event.pressed and not event.is_action("left") and not event.is_action("right")) or event is InputEventMouseButton:
				done.emit()
				tween=create_tween()
				await tween.tween_property(self,"scale",Vector2(.1,.1),.2).finished
				self.queue_free()
	
func show_text():
	change_state(state.reading)
	text.text=words
	text.visible_ratio=0
	tween=create_tween()
	tween.tween_property(text,"visible_ratio",1,len(words)*.03)
	await tween.finished
	change_state(state.finished)
	

func change_state(next_state):
	current_state=next_state
	if next_state==state.finished and delay!=null:
		await get_tree().create_timer(delay).timeout
		done.emit()
		tween=create_tween()
		await tween.tween_property(self,"scale",Vector2(.1,.1),.2).finished
		self.queue_free()
