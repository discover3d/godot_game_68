class_name StringEventResource
extends Resource

signal _event(value: String)


func register(callback: Callable):
	_event.connect(callback)
	pass


func emit(param: String):
	_event.emit(param)
	pass
