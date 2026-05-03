class_name StringEventEmitter
extends Node

@export var _event: StringEventResource
@export var _string: String


func emit():
	_event.emit(_string)
