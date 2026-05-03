class_name SquareGrid
extends Node2D

@export var _cell_prefab: PackedScene
@export var _size: Vector2i
@export var _cell_size: Vector2
@export var _gap: Vector2

var _cell_list: Array[GridCell]
var _cells: Dictionary
var _grid_capacity: int


func _ready():
	_grid_capacity = _size.x * _size.y
	var index: int = 0

	for y in range(_size.y):
		for x in range(_size.x):
			var current := Vector2(x + 0.5, y + 0.5)
			var pos := (_cell_size + _gap) * (current - Vector2(_size) / 2)

			var grid_cell := _cell_prefab.instantiate() as GridCell
			grid_cell.name = "%sCell %d,%d" % [name, y + 1, x + 1]
			add_child(grid_cell)
			grid_cell.position = pos

			grid_cell.init(self, x, y, index)
			_cell_list.append(grid_cell)
			_cells[Vector2i(x, y)] = grid_cell

			index += 1


func get_size() -> Vector2i:
	return _size


func capacity() -> int:
	return _grid_capacity


func get_cell_from_index(index: int) -> GridCell:
	if index < 0 or index >= _cell_list.size():
		return null
	return _cell_list[index]


func get_cell(coords: Vector2i) -> GridCell:
	return _cells[coords] if _cells.has(coords) else null


func get_cell_list() -> Array[GridCell]:
	return _cell_list


func has(cell: GridCell) -> bool:
	return _cell_list.has(cell)
