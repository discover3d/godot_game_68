extends Node

var _rngs = {}
const DEFAULT := "default"
var _default: RandomNumberGenerator


func init() -> void:
	_create_default()

func _create_default() -> void:
	_default = RandomNumberGenerator.new()
	_rngs[DEFAULT] = _default
	_default.randomize()

func get_generator(random_name: String) -> RandomNumberGenerator:
	# if not in dictionary then add to_inclusive dictionary
	if _rngs.has(random_name):
		return _rngs[random_name]
	var rng = RandomNumberGenerator.new()
	rng.randomize()
	_rngs[random_name] = rng
	return rng


func set_default_seed(p_seed: int) -> void:
	_default.seed = p_seed


func randf() -> float:
	return _default.randf()


func randf_range(from_inclusive: float, to_inclusive: float) -> float:
	return _default.randf_range(from_inclusive, to_inclusive)


func randi() -> int:
	return _default.randi()


func randi_range(from_inclusive: int, to_inclusive: int) -> int:
	return _default.randi_range(from_inclusive, to_inclusive)


func randfn(mean := 0.0, deviation := 1.0) -> float:
	return _default.randfn(mean, deviation)


func shuffle(array: Array, rng: RandomNumberGenerator = null) -> void:
	rng = rng if rng != null else _default
	for i in range(0, array.size() - 1):
		var current_element = array[i]

		var rand_index = rng.randi_range(i, array.size() - 1)
		array[i] = array[rand_index]
		array[rand_index] = current_element

	pass


func pick_random(array: Array, rng: RandomNumberGenerator = null) -> Variant:
	rng = rng if rng != null else _default
	var random_index = rng.randi_range(0, array.size() - 1)
	return array[random_index]


func get_rngs_dictionary() -> Dictionary[String, RandomNumberGenerator]:
	return _rngs

func set_rngs_from_dictionary(dic: Dictionary[String, RandomNumberGenerator]) -> void:
	_rngs = dic.duplicate(true)
	if _rngs.has(DEFAULT):
		_default = _rngs[DEFAULT]
	else:
		_create_default()
