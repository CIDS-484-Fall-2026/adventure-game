class_name State_Walk extends State

@export var move_speed: float = 75
@onready var idle: State = $"../Idle"
@onready var attack: State = $"../Attack"


# what happens when the player enters this state
func Enter() -> void:
	player.updateAnimation("walk")
	pass


# what happens when the player exits this state
func Exit() -> void:
	pass


func Process (_delta: float) -> State:
	if player.direction == Vector2.ZERO:
		return idle
	
	player.velocity = player.direction * move_speed
	
	if player.setDirection():
		player.updateAnimation("walk")
	
	return null


func Physics (_delta: float) -> State:
	return null

# what happnes with input events in this state
func handleInput (_event: InputEvent) -> State:
	if _event.is_action_pressed("attack"):
		return attack
	return null
