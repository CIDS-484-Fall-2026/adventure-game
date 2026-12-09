class_name Enemy extends CharacterBody2D

signal directionchanged(new_direction : Vector2)
signal enemy_damaged(hurt_box : Hurt_Box)
signal enemy_destroyed(hurt_box : Hurt_Box)

const DIR =[Vector2.RIGHT, Vector2.DOWN, Vector2.LEFT, Vector2.UP]

@export var hp : int = 3

var cardinal_direction: Vector2 = Vector2.DOWN
var direction: Vector2 = Vector2.ZERO
var player : Player
var invulnerable : bool = false

@onready var animated_sprite_2d: AnimatedSprite2D = $Sprite2D
@onready var hit_box : HitBox = $HitBox
@onready var state_machine : EnemyStateMachine = $EnemyStateMachine


func _ready() -> void:
	state_machine.Initialize(self)
	player = PlayerManager.player
	hit_box.Damaged.connect(take_damage)
	pass 


func _process(_delta: float) -> void:
	pass


func _physics_process(_delta: float) -> void:
	move_and_slide()


func setDirection(_new_direction) -> bool:
	direction = _new_direction
	
	if direction == Vector2.ZERO:
		return false
	
	var direction_id : int = int(round((direction + cardinal_direction * 0.1).angle()/TAU*DIR.size()))
	var new_dir = DIR[direction_id]
	
	if new_dir == cardinal_direction:
		return false
	
	
	cardinal_direction = new_dir
	directionchanged.emit(new_dir)
	animated_sprite_2d.scale.x = -1 if cardinal_direction == Vector2.LEFT else 1
	return true


func updateAnimation(state : String) -> void:
	animated_sprite_2d.play(state)
	pass


func take_damage(hurt_box : Hurt_Box) -> void:
	if invulnerable == true:
		return
	hp -= hurt_box.damage
	if hp > 0:
		enemy_damaged.emit(hurt_box)
	else:
		enemy_destroyed.emit(hurt_box)
