class_name NodeEventResource
extends Resource

signal _event(value: Node2D)


func register(callback: Callable):
	_event.connect(callback)
	pass


func emit(param: Node2D):
	_event.emit(param)
	pass
