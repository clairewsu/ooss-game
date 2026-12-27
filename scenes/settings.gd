extends CanvasLayer
@onready var sfx=AudioServer.get_bus_index("sfx")
@onready var bgm=AudioServer.get_bus_index("bgm")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AudioStreamPlayer.stream.loop=false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_bgm_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(bgm,linear_to_db($Container/VBoxContainer/bgm.value))


func _on_sfx_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(sfx,linear_to_db($Container/VBoxContainer/sfx.value))
