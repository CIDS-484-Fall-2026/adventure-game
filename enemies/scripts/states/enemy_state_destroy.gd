class_name EnemyStateDestroy extends EnemyState

@export var anim_name : String = "destroy"
@export var knockback_speed : float = 200.0
@export var dec_speed : float = 10

@export_category("AI")

var damage_position : Vector2
var direction : Vector2

func init() -> void:
	enemy.enemy_destroyed.connect(on_enemy_destroyed)
	pass


func Enter() -> void:
	enemy.invulnerable = true
	direction = enemy.global_position.direction_to(damage_position)
	
	enemy.setDirection(direction)
	enemy.velocity = direction * -knockback_speed

	enemy.updateAnimation(anim_name)
	enemy.animated_sprite_2d.animation_finished.connect(on_animation_finished)
	pass


func Exit() -> void:
	pass


func process (_delta: float) -> EnemyState:
	enemy.velocity -= enemy.velocity * dec_speed * _delta
	return null


func physics (_delta: float) -> EnemyState:
	return null
	
func on_enemy_destroyed(hurt_box : Hurt_Box) -> void:
	damage_position = hurt_box.global_position
	state_machine.ChangeState(self)

func on_animation_finished() -> void:
	enemy.queue_free()
