class_name GameEventEmitter
extends Node

@export var _event: GameEventResource


func emit():
	_event.emit()
