class_name GameEventResource
extends Resource

signal _event


func register(callback: Callable):
	_event.connect(callback)
	pass


func unregister(callback: Callable) -> void:
	_event.disconnect(callback) 


func emit():
	_event.emit()
	pass
