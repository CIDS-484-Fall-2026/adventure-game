class_name Player_Interactions extends Node2D

@onready var player: Player = $".."

func _ready():
	player.DirectionChanged.connect(UpdateDirection)
	pass

func UpdateDirection (new_direction : Vector2) -> void:
	match new_direction:
		Vector2.LEFT:
			rotation_degrees = -130
		Vector2.RIGHT:
			rotation_degrees = 0
		Vector2.UP:
			rotation_degrees = -60
		Vector2.DOWN:
			rotation_degrees = 120
		_:
			rotation_degrees = 0
	pass
