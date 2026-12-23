class_name State extends Node

static var player: Player
static var state_machine: PlayerStateMachine


func Enter() -> void:
	pass

func init() -> void:
	pass


func Exit() -> void:
	pass


func Process (_delta: float) -> State:
	return null


func Physics (_delta: float) -> State:
	return null

# what happnes with input events in this state
func handleInput (_delta: InputEvent) -> State:
	return null
