extends Node2D


var npc = preload("res://Scenes/passive_npc.tscn")

var spawn_stall = 10

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	spawn_stall -= delta
	if(spawn_stall <= 0):
		var NPC = npc.instantiate()
		NPC.position.x = position.x
		NPC.position.y = position.y
		get_tree().current_scene.add_child(NPC)
		spawn_stall = 10
