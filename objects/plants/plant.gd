class_name Plant extends Node2D


func _ready():
	$HitBox.Damaged.connect(TakeDamage)
	pass

func TakeDamage(hurt_box : Hurt_Box) -> void:
	queue_free()
	pass
