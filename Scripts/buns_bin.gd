extends Node2D

@export var label : Label

var inside = false

func _ready() -> void:
	label.hide()

func _process(_delta: float) -> void:
	if(inside):
		if(Input.is_action_just_pressed("enter")):
			global.bun = true


func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("Player")):
		inside = true
		label.show()


func _on_area_2d_body_exited(body: Node2D) -> void:
	if(body.name.begins_with("Player")):
		inside = false
		label.hide()
