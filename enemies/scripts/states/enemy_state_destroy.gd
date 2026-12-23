class_name EnemyStateDestroy extends EnemyState

const PICKUP = preload("res://items/item_pickup/item_pickup.tscn")

@export var anim_name : String = "destroy"
@export var knockback_speed : float = 200.0
@export var dec_speed : float = 10

@export_category("AI")

@export_category("Item Drops")
@export var drops : Array[DropData]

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
	drop_items()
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

func drop_items() -> void:
	if drops.size() == 0:
		return
	
	for i in drops.size():
		if drops[i] == null or drops[i] == null:
			continue
		var drop_count : int = drops[i].get_drop_count()
		for j in drop_count:
			var drop : ItemPickup = PICKUP.instantiate() as ItemPickup
			drop.item_data = drops[i].item
			enemy.get_parent().call_deferred("add_child", drop)
			drop.global_position = enemy.global_position
			drop.velocity = enemy.velocity.rotated(randf_range(-1.5, 1.5)) * randf_range(0.19, 0.75)
