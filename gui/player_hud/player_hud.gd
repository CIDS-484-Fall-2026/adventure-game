extends CanvasLayer

var hearts : Array[Heart_GUI] = []



func _ready() -> void:
	for child in $Control/HFlowContainer.get_children():
		if child is Heart_GUI:
			hearts.append(child)
			child.visible = false
	pass 

func update_hp(_hp : int, _max_hp : int) -> void:
	update_maxhp(_max_hp)
	for i in _max_hp:
		update_heart(i, _hp)
	pass

func update_heart(_index : int, _hp : int) -> void:
	var value : int = clampi(_hp - _index * 2, 0, 2)
	hearts[_index].value = value
	pass

func update_maxhp(_max_hp : int) -> void:
	var heart_count : int = round(_max_hp * 0.5)
	for i in hearts.size():
		if i < heart_count:
			hearts[i].visible = true
		else:
			hearts[i].visible = false
	pass
