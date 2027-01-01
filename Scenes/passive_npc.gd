extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var inside = false

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	move_and_slide() 


func _on_passive_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("Player")):
		inside = true
	else:
		print(body.name)


func _on_passive_body_exited(body: Node2D) -> void:
	if(body.name.begins_with("Player")):
		inside = false
		
func _process(_delta: float) -> void:
	if(inside && Input.is_action_just_pressed("enter")):
		queue_free()
