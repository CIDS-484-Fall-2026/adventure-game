class_name EnemyStateIdle extends EnemyState

@export var anim_name : String = "idle"

@export_category("AI")
@export var state_duration_min : float = 0.5
@export var state_duration_max : float = 1.5
@export var after_idle : EnemyState

var timer : float= 0.0


func init() -> void:
	pass


func Enter() -> void:
	enemy.velocity = Vector2.ZERO
	timer = randf_range(state_duration_min, state_duration_max)
	enemy.updateAnimation(anim_name)
	pass


func Exit() -> void:
	pass


func process (_delta: float) -> EnemyState:
	timer -= _delta
	if timer <= 0:
		return after_idle
	return null


func physics (_delta: float) -> EnemyState:
	return null
