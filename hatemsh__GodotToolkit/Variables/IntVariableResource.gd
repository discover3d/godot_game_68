class_name IntVariableResource
extends Resource

signal _value_changed(old_value: int, new_value: int)

@export var value: int:
	get:
		return value
	set(new_value):
		var old_value = value
		value = new_value
		_value_changed.emit(old_value, new_value)


func register(callable: Callable):
	_value_changed.connect(callable)
