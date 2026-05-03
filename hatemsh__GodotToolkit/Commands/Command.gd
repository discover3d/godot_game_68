class_name Command
extends RefCounted

var _do: Callable
var _undo: Callable


func _init(do: Callable, p_undo: Callable = Callable()):
	_do = do
	_undo = p_undo


func execute() -> void:
	_do.call()


func is_undoable() -> bool:
	return _undo.is_valid()


func undo() -> void:
	if is_undoable():
		_undo.call()
	else:
		printerr("Calling undo on an undoable command")
