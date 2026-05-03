class_name FloatEventResource
extends Resource

signal _event(value: float)


func register(callback: Callable):
	_event.connect(callback)
	pass


func emit(param: float):
	_event.emit(param)
	pass
