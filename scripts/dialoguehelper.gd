extends Resource
class_name dialoguehelper
@export_enum("solaris","eden") var speaker_name
@export_multiline var text:String
@export var override:bool
@export var delay:int
var speaker:Node2D
var other:Node2D
var bob:Node2D

func special_action():
	pass
