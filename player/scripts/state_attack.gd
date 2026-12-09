class_name State_Attack extends State

var attacking : bool = false

@onready var walk: State = $"../Walk"
@onready var idle: State= $"../Idle"

@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"
@onready var hurt_box: Hurt_Box = $"../../Interactions/HurtBox"


# what happens when the player enters this state
func Enter() -> void:
	player.updateAnimation("attack")
	animated_sprite_2d.animation_finished.connect(endAttack)
	
	attacking = true
	await get_tree().create_timer(0.2).timeout
	hurt_box.monitoring = true
	
	pass


# what happens when the player exits this state
func Exit() -> void:
	animated_sprite_2d.animation_finished.disconnect(endAttack)
	
	attacking = false
	hurt_box.monitoring = false
	pass


func Process (_delta: float) -> State:
	player.velocity = Vector2.ZERO
	
	if attacking == false:
		if player.direction == Vector2.ZERO:
			return idle
		else:
			return walk
	return null


func Physics (_delta: float) -> State:
	return null

# what happnes with input events in this state
func handleInput (_delta: InputEvent) -> State:
	return null


func endAttack() -> void:
	attacking = false
