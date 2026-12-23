@tool
class_name TreasureChest extends Node2D


@export var item_data : ItemData: set = _set_item_data
@export var quantity : int = 1 : set = _set_quantity

@onready var sprite: Sprite2D = $ItemSprite
@onready var label: Label = $ItemSprite/Label
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var interact_area: Area2D = $Area2D

var is_open : bool = false

func _ready() -> void:
	update_label()
	update_texture()
	if Engine.is_editor_hint():
		return
	
	interact_area.area_entered.connect(_on_area_entered)
	interact_area.area_exited.connect(_on_area_exit)
	pass


func _set_item_data(value : ItemData) -> void:
	item_data = value
	update_texture() 
	pass

func _set_quantity(value : int) -> void:
	quantity = value
	update_label()
	pass

func player_interact() -> void:
	if is_open == true:
		return
	
	is_open = true
	animation_player.play("open_chest")
	if item_data and quantity > 0:
		PlayerManager.INVENTORY_DATA.add_item(item_data, quantity)
	
	pass

func _on_area_entered(_a : Area2D) -> void:
	PlayerManager.interact_pressed.connect(player_interact)
	pass

func _on_area_exit(_a : Area2D) -> void:
	PlayerManager.interact_pressed.disconnect(player_interact)
	pass

func update_texture() -> void:
	if item_data and sprite:
		sprite.texture = item_data.texture

func update_label() -> void:
	if label:
		if quantity <= 1:
			label.text = ""
		else:
			label.text = "x" + str(quantity)
