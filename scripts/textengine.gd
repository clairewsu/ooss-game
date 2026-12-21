extends CanvasLayer
@onready var text=$PanelContainer/MarginContainer/Label
var tween:Tween
var queue=[]
var speaker_queue=[]
var leftsprite_queue=[]
var rightsprite_queue=[]
var bg_queue=[]
var stop=false
signal done

enum state {ready,reading,finished}
var current_state=state.ready

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide_text()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	match current_state:
		state.ready:
			if not queue.is_empty():
				show_text()
			else:
				done.emit()
		#state.finished:
			#if $AudioStreamPlayer2D.playing:
			#	$AudioStreamPlayer2D.stop()
	
func _unhandled_input(event):
	match current_state:
		state.reading:
			#if not $AudioStreamPlayer2D.playing:
			#	$AudioStreamPlayer2D.play()
			if (event is InputEventKey and event.pressed and not event.is_echo()) or event is InputEventMouseButton and event.pressed:
				text.visible_ratio=1
				tween.stop()
				change_state(state.finished)
		state.finished:
			if (event is InputEventKey and event.pressed and not event.is_echo()) or event is InputEventMouseButton and event.pressed:
				change_state(state.ready)
				hide_text()
		
func hide_text():
	text.text=""
	
func show_text():
	change_state(state.reading)
	var words=queue.pop_front()
	var current_speaker=speaker_queue.pop_front()
	$leftsprite.texture=leftsprite_queue.pop_front()
	$rightsprite.texture=rightsprite_queue.pop_front()
	$bgtexture.texture=bg_queue.pop_front()
	match current_speaker:
		0:
			$leftsprite_speech.hide()
			$rightsprite_speech.hide()
			text.horizontal_alignment=0
		1:
			$leftsprite_speech.show()
			$rightsprite_speech.hide()
			text.horizontal_alignment=0
		2:
			$leftsprite_speech.hide()
			$rightsprite_speech.show()
			text.horizontal_alignment=2
	text.text=words
	$PanelContainer.show()
	text.visible_ratio=0
	tween=create_tween()
	tween.tween_property(text,"visible_ratio",1,len(words)*.03)
	await tween.finished
	change_state(state.finished)
	
func change_state(next_state):
	current_state=next_state

func queue_text(speaker,next_text,texture1,texture2,bg):
	speaker_queue.push_back(speaker)
	queue.push_back(next_text)
	leftsprite_queue.push_back(texture1)
	rightsprite_queue.push_back(texture2)
	bg_queue.push_back(bg)
