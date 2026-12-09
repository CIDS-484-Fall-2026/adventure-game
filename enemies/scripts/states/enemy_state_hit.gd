class_name EnemyStateHit extends EnemyState

@export var anim_name : String = "hit"
@export var knockback_speed : float = 200.0
@export var dec_speed : float = 10

@export_category("AI")
@export var next_state : EnemyState

var damage_position : Vector2
var direction : Vector2
var animation_finished : bool = false

func init() -> void:
	enemy.enemy_damaged.connect(on_enemy_damaged)
	pass


func Enter() -> void:
	enemy.invulnerable = true
	animation_finished = false
	
	direction = enemy.global_position.direction_to(damage_position)
	
	enemy.setDirection(direction)
	enemy.velocity = direction * -knockback_speed

	enemy.updateAnimation(anim_name)
	enemy.animated_sprite_2d.animation_finished.connect(on_animation_finished)
	pass


func Exit() -> void:
	enemy.invulnerable = false
	enemy.animated_sprite_2d.animation_finished.disconnect(on_animation_finished)
	pass


func process (_delta: float) -> EnemyState:
	if animation_finished == true:
		return next_state
	enemy.velocity -= enemy.velocity * dec_speed * _delta
	return null


func physics (_delta: float) -> EnemyState:
	return null
	
func on_enemy_damaged(hurt_box : Hurt_Box) -> void:
	damage_position = hurt_box.global_position
	state_machine.ChangeState(self)

func on_animation_finished() -> void:
	animation_finished = true
