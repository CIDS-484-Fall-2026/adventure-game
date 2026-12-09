class_name Hurt_Box extends Area2D

@export var damage : int = 1

func _ready() -> void:
	area_entered.connect(AreaEntered)
	pass
	

func AreaEntered( a : Area2D ) -> void:
	if a is HitBox:
		a.TakeDamage( self )
	pass
