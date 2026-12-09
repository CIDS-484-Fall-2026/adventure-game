class_name EnemyStateWander extends EnemyState

@export var anim_name : String = "walk"
@export var walk_speed : float = 20.0

@export_category("AI")
@export var state_animation_duration : float = 0.625
@export var animation_cycles_min : int = 1
@export var animation_cycles_max : int = 3
@export var next_state : EnemyState

var timer : float= 0.0
var direction : Vector2


func init() -> void:
	pass


func Enter() -> void:
	timer = randi_range(animation_cycles_min, animation_cycles_max) * state_animation_duration
	var rand = randi_range(0, 3)
	direction = enemy.DIR[rand]
	enemy.velocity = direction * walk_speed
	enemy.setDirection(direction)
	enemy.updateAnimation(anim_name)
	pass


func Exit() -> void:
	pass


func process (_delta: float) -> EnemyState:
	timer -= _delta
	if timer <= 0:
		return next_state
	return null


func physics (_delta: float) -> EnemyState:
	return null
