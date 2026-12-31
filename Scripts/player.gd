extends CharacterBody2D

const SPEED = 600.0
const JUMP_VELOCITY = -600.0
@export var animation : AnimationPlayer
@export var sprite : Sprite2D

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		animation.play("Jump")
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		if(is_on_floor()):
			animation.play("Walk")
		velocity.x = direction * SPEED
		if(direction > 0):
			sprite.flip_h = false
		else:
			sprite.flip_h = true
	else:
		if(is_on_floor()):
			animation.play("Idle")
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
