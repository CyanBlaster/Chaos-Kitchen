extends Node2D

var inside = false
func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	if(inside):
		if(Input.is_action_just_pressed("enter")):
			hide()


func _on_pan_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("Player")):
		inside = true


func _on_pan_body_exited(body: Node2D) -> void:
	if(body.name.begins_with("Player")):
		inside = false
