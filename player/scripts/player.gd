class_name Player extends CharacterBody2D

var cardinal_direction: Vector2
var direction: Vector2
const DIR =[Vector2.RIGHT, Vector2.DOWN, Vector2.LEFT, Vector2.UP]

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var effects: AnimationPlayer = $Effects
@onready var state_machine: PlayerStateMachine = $StateMachine
@onready var hit_box: HitBox = $HitBox



signal DirectionChanged(new_direction : Vector2)
signal damaged(hurt_box : Hurt_Box)

var invulnerable : bool = false
var hp : int = 6
var max_hp : int = 6

func _ready():
	PlayerManager.player = self
	state_machine.Initialize(self)
	hit_box.Damaged.connect(take_damage)
	update_hp(99)
	pass

func _process(delta):
	direction = Vector2(
		Input.get_axis("walk_left", "walk_right"), 
		Input.get_axis("walk_up", "walk_down")
		).normalized()
	pass
	
func _physics_process(delta):
	move_and_slide()
	

func setDirection() -> bool:

	if direction == Vector2.ZERO:
		return false
	
	var direction_id : int = int(round((direction + cardinal_direction * 0.1).angle()/TAU*DIR.size()))
	var new_dir = DIR[direction_id]
	
	if new_dir == cardinal_direction:
		return false
	
	
	cardinal_direction = new_dir
	DirectionChanged.emit(new_dir)
	animated_sprite_2d.scale.x = -1 if cardinal_direction == Vector2.LEFT else 1
	return true


func updateAnimation(state : String) -> void:
	animated_sprite_2d.play(state)
	pass

#func animDirection() -> String:
	#if cardinal_direction == Vector2.DOWN:
		#return "down"
	#elif cardinal_direction == Vector2.UP:
		#return "up"
	#else:
		#return "side"

func take_damage(hurt_box : Hurt_Box) -> void:
	if invulnerable == true:
		return
	update_hp(-hurt_box.damage)
	
	if hp > 0:
		damaged.emit(hurt_box)
	else:
		damaged.emit(hurt_box)
		update_hp(99)
	pass

func update_hp(delta : int) -> void:
	hp = clampi(hp + delta, 0, max_hp)
	PlayerHud.update_hp(hp, max_hp)
	pass

func make_invulnerable(duration : float = 1.0) -> void:
	invulnerable = true
	hit_box.monitoring = false
	
	await get_tree().create_timer(duration).timeout
	invulnerable = false
	hit_box.monitoring = true
	pass
