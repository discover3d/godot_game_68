class_name NodeEventEmitter
extends Node

@export var _event: NodeEventResource
@export var _node: Node2D


func emit():
	_event.emit(_node)
