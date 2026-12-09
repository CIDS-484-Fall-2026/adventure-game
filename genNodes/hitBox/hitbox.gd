class_name HitBox extends Area2D

signal Damaged( hurt_box : Hurt_Box )

func TakeDamage ( hurt_box : Hurt_Box ) -> void :
	Damaged.emit(hurt_box)
