class_name GridCell
extends Node2D

var _coords: Vector2i
var _index: int
var _grid: SquareGrid


func init(grid: SquareGrid, x: int, y: int, index: int):
	_grid = grid
	_coords = Vector2i(x, y)
	_index = index


func get_coords() -> Vector2i:
	return _coords


func get_cell_index() -> int:
	return _index


func get_grid() -> SquareGrid:
	return _grid


func distance_from(other_cell: GridCell) -> int:
	var other_coords := other_cell.get_coords()
	return abs(_coords.x - other_coords.x) + abs(_coords.y - other_coords.y)


func is_in_diagonal_with(other_cell: GridCell) -> bool:
	var other_coords := other_cell.get_coords()
	return abs(_coords.x - other_coords.x) == abs(_coords.y - other_coords.y)


func is_in_line_with(other_cell: GridCell) -> bool:
	var other_coords := other_cell.get_coords()
	return _coords.x == other_coords.x || _coords.y == other_coords.y


func is_in_diagonal_or_line_with(other_cell: GridCell) -> bool:
	return is_in_diagonal_with(other_cell) || is_in_line_with(other_cell)


func is_adjacent_to(other_cell: GridCell) -> bool:
	return distance_from(other_cell) == 1


func is_surrounded_by(other_cell: GridCell) -> bool:
	return is_adjacent_to(other_cell) || is_diagonally_adjacent(other_cell)


func is_diagonally_adjacent(other_cell: GridCell) -> bool:
	return distance_from(other_cell) == 2 && is_in_diagonal_with(other_cell)

func is_in_same_column(other_cell: GridCell) -> bool:
	return _coords.x == other_cell.get_coords().x

func is_in_same_row(other_cell: GridCell) -> bool:
	return _coords.y == other_cell.get_coords().y

func is_above(other_cell: GridCell) -> bool:
	return _coords.y < other_cell.get_coords().y

func is_below(other_cell: GridCell) -> bool:
	return _coords.y > other_cell.get_coords().y

func is_to_right_of(other_cell: GridCell) -> bool:
	return _coords.x > other_cell.get_coords().x

func is_to_left_of(other_cell: GridCell) -> bool:
	return _coords.x < other_cell.get_coords().x
