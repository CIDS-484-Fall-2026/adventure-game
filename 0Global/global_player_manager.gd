extends Node

const PLAYER = preload("uid://dk0ib80fxqrr")


var player : Player
var player_spawn : bool = false

func _ready() -> void:
	add_player_inst()
	await get_tree().create_timer(0.2).timeout
	player_spawn = true


func add_player_inst() -> void:
	player = PLAYER.instantiate()
	add_child(player)
	pass

func set_player_position(_new_pos : Vector2) -> void:
	player.global_position = _new_pos
	pass

func as_parent(p : Node2D) -> void:
	if player.get_parent():
		player.get_parent().remove_child(player)
	p.add_child(player)

func unparent_player(np : Node2D) -> void:
	np.remove_child(player)
