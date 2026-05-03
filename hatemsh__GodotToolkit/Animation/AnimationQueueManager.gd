extends Node

var _queue := []
var _grouping := false
var _begins_called := 0

var _tween_group: TweenGroup
var _is_playing := false

const LONGEST := 0.35
const LONG := 0.30
const MEDIUM := 0.25
const SHORT := 0.20
const SHORTEST := 0.10


func is_playing() -> bool:
	return _is_playing


func queue_callback(callback: Callable) -> void:
	var tween := get_tree().create_tween()
	tween.tween_callback(callback)
	queue(tween)


func queue_interval(duration: float) -> void:
	var tween := get_tree().create_tween()
	tween.tween_interval(duration)
	queue(tween)


func queue(tween: Tween) -> void:
	tween.stop()

	if _grouping:
		_tween_group.add_tween(tween)
		return

	_add_to_queue(tween)


func _add_to_queue(tween_or_group):
	_queue.append(tween_or_group)

	if _queue.size() - 1 == 0:
		_try_play()


func begin() -> void:
	_begins_called += 1
	if _grouping:
		return

	_grouping = true
	_tween_group = TweenGroup.new()


func commit() -> void:
	_begins_called -= 1
	assert(_begins_called >= 0, "Error: commit called more times than being")
	if _begins_called == 0:
		_grouping = false
		_add_to_queue(_tween_group)
		_tween_group = null


func _try_play():
	if _queue.size() == 0:
		_is_playing = false
		return
	_is_playing = true

	var tween_or_group = _queue.front()

	tween_or_group.finished.connect(_on_animation_finished)
	tween_or_group.play()
	tween_or_group.custom_step(0.001)


func _on_animation_finished():
	_queue.remove_at(0)
	_try_play()


func get_new_tween(node: Node) -> Tween:
	var tween = node.create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_QUAD)
	return tween


class TweenGroup:
	extends RefCounted

	signal finished
	var _tweens: Array[Tween]
	var _finsihed_counter := 0

	func add_tween(tween: Tween):
		_tweens.append(tween)
		tween.finished.connect(on_tween_finished)

	func play():
		if _tweens.size() == 0:
			finished.emit()
			return

		for tween in _tweens:
			tween.play()

	func custom_step(step: float):
		for tween in _tweens:
			tween.custom_step(step)

	func on_tween_finished():
		_finsihed_counter += 1
		if _finsihed_counter == _tweens.size():
			finished.emit()
