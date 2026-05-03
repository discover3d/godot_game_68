class_name IntEventResource
extends Resource

signal _event(value: int)


func register(callback: Callable):
	_event.connect(callback)
	pass


func emit(param: int):
	_event.emit(param)
	pass
