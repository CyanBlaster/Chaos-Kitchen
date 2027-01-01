extends CharacterBody2D

var corpse = preload("res://Scenes/corpse.tscn")
const SPEED = 1600.0

var health = 3

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	var location = Vector2(global.positionX, global.positionY)
	var direction := global_position.direction_to(location)
	velocity.x = direction.x * delta * SPEED
	move_and_slide()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if(area.name.begins_with("Attack")):
		health -= 1
		if (health <= 0):
			global.money += 1
			var c = corpse.instantiate()
			c.position.x = position.x
			c.position.y = position.y + 40
			get_tree().current_scene.add_child(c)
			queue_free()
