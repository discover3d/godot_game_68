class_name IntEventEmitter
extends Node

@export var _event: IntEventResource
@export var _value: int


func emit():
	_event.emit(_value)
