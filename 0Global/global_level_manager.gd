extends Node


var current_tile_bounds : Array[Vector2]
signal tile_bounds_change(bounds : Array[Vector2])

func ChangeTileBounds(bounds : Array[Vector2]) -> void:
	current_tile_bounds = bounds
	tile_bounds_change.emit(bounds)
	
