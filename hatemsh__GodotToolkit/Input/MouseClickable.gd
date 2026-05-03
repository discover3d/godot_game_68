class_name MouseClickable

extends Area2D

signal on_left_click
signal on_middle_click
signal on_right_click
signal long_click_started
signal long_click_ended
signal on_mouse_down
signal on_mouse_up

var _object_pressed := false
var _long_click_triggered := false
var _press_time := 0
var _pressed_button_index := -1

const LONG_CLICK_THRESHOLD = 500


func force_left_click():
	on_left_click.emit()


func force_middle_click():
	on_middle_click.emit()


func force_right_click():
	on_right_click.emit()


func _unhandled_input(event):
	if not event is InputEventMouseButton:
		return

	var mouse_over = _is_mouse_over_area()
	if not mouse_over:
		return

	if event.pressed:
		_object_pressed = true
		_press_time = Time.get_ticks_msec()
		_pressed_button_index = event.button_index
		on_mouse_down.emit()
		# Consume the event by returning true
		get_viewport().set_input_as_handled()
	else:
		if event.button_index == _pressed_button_index:
			_object_pressed = false
			_pressed_button_index = -1
			on_mouse_up.emit()
			if not _long_click_triggered:
				match event.button_index:
					MOUSE_BUTTON_LEFT:
						on_left_click.emit()
					MOUSE_BUTTON_RIGHT:
						on_right_click.emit()
					MOUSE_BUTTON_MIDDLE:
						on_middle_click.emit()
			else:
				end_long_click()
			get_viewport().set_input_as_handled()


func _mouse_exit():
	_object_pressed = false
	_pressed_button_index = -1
	if _long_click_triggered:
		end_long_click()


func _process(_delta):
	if _object_pressed and not _long_click_triggered and _pressed_button_index == MOUSE_BUTTON_LEFT:
		if Time.get_ticks_msec() - _press_time > LONG_CLICK_THRESHOLD:
			long_click()


func long_click():
	_long_click_triggered = true
	long_click_started.emit()


func end_long_click():
	_long_click_triggered = false
	long_click_ended.emit()


func _is_mouse_over_area() -> bool:
	if not is_visible_in_tree():
		return false

	var space_state = get_world_2d().direct_space_state
	var params = PhysicsPointQueryParameters2D.new()
	params.position = get_global_mouse_position()
	params.collide_with_areas = true
	params.collide_with_bodies = false

	var results := space_state.intersect_point(params)

	if results.size() < 1:
		return false

	for dic in results:
		if dic["collider"] == self:
			return true

	return false
