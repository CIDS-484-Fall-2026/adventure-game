class_name State_Hit extends State

@export var invul_duration : float = 1.0
@export var knockback_speed : float = 200.0
@export var dec_speed : float = 10

var hurt_box : Hurt_Box
var direction : Vector2
var next_state : State = null

@onready var idle: State = $"../Idle"

func init() -> void:
	player.damaged.connect(player_damaged)


func Enter() -> void:
	
	player.animated_sprite_2d.animation_finished.connect(animation_finished)
	
	direction = player.global_position.direction_to(hurt_box.global_position)
	player.velocity = direction * -knockback_speed
	player.setDirection()
	player.updateAnimation("hit")
	
	player.make_invulnerable(invul_duration)
	player.effects.play("damaged")
	pass



func Exit() -> void:
	next_state = null
	player.animated_sprite_2d.animation_finished.disconnect(animation_finished)
	pass


func Process (_delta: float) -> State:
	player.velocity -= player.velocity * dec_speed * _delta
	return next_state


func Physics (_delta: float) -> State:
	return null

# what happnes with input events in this state
func handleInput (_event: InputEvent) -> State:

	return null

func player_damaged(_hurt_box : Hurt_Box) -> void:
	hurt_box = _hurt_box
	state_machine.ChangeState(self)
	pass

func animation_finished() -> void:
	next_state = idle
