class_name FloatVariableResource
extends Resource

signal _value_changed(old_value: float, new_value: float)

@export var value: float:
	get:
		return value
	set(new_value):
		var old_value = value
		value = new_value
		_value_changed.emit(old_value, new_value)


func register(callable: Callable):
	_value_changed.connect(callable)
