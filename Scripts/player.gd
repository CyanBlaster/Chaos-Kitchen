extends CharacterBody2D

const SPEED = 600.0
const JUMP_VELOCITY = -600.0
@export var animation : AnimationPlayer
@export var sprite : Sprite2D
@export var attack_animation : AnimationPlayer
@export var sprite2 : Sprite2D
@export var attack_area : CollisionShape2D

@export var bun1 : Sprite2D
@export var patty : Sprite2D
@export var bun2 : Sprite2D

@export var pan : Sprite2D
@export var pan_animation : AnimationPlayer

@export var money_tracker : Label

var pan_equip = false

var attack = 0
var attack_direction = 1
var give = false

func _ready() -> void:
	sprite.show()
	sprite2.hide()
	attack_area.disabled = true
	pan.hide()
	
func _physics_process(delta: float) -> void:
	global.positionX = position.x
	global.positionY = position.y
	if not is_on_floor():
		animation.play("Jump")
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		attack_direction = direction
		if(is_on_floor()):
			animation.play("Walk")
		velocity.x = direction * SPEED
		if(direction > 0):
			sprite.flip_h = false
			sprite2.flip_h = false
			pan.flip_h = false
		else:
			sprite.flip_h = true
			sprite2.flip_h = true
			pan.flip_h = true
	else:
		if(is_on_floor()):
			animation.play("Idle")
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()

func _process(delta: float) -> void:
	money_tracker.text = "Money: " + str(global.money)
	
	if(global.bun):
		bun1.show()
		bun2.show()
	else:
		bun1.hide()
		bun2.hide()
	if(global.patty):
		patty.show()
	else:
		patty.hide()
	if(attack > 0):
		attack_area.disabled = false
		attack -= delta
		if(attack <= 0):
			attack_area.disabled = true
	if(Input.is_action_just_pressed("swing") && pan_equip):
		attack = 0.5
		sprite2.show()
		sprite.hide()
		pan.show()
		pan_animation.play("pan")
		attack_animation.play("Swing")
		await attack_animation.animation_finished
		sprite2.hide()
		sprite.show()
		pan.hide()
	
	if(give && Input.is_action_just_pressed("enter")):
			global.patty = false
			global.bun = false
			
func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("passive") or body.name.begins_with("Passive")):
		give = true

func _on_area_2d_area_entered(area: Area2D) -> void:
	if(area.name.begins_with("passive") or area.name.begins_with("Passive")):
		give = true

func _on_area_2d_area_exited(area: Area2D) -> void:
	if(area.name.begins_with("passive") or area.name.begins_with("Passive")):
		give = false
	elif(area.name.begins_with("pan")):
		pan_equip = true
	
func _on_area_2d_body_exited(body: Node2D) -> void:
	if(body.name.begins_with("passive") or body.name.begins_with("Passive")):
		give = false
