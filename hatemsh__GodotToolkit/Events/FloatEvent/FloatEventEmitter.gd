class_name FloatEventEmitter
extends Node

@export var _event: FloatEventResource
@export var _value: float


func emit():
	_event.emit(_value)
