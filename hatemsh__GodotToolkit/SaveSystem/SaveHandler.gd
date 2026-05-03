extends Node
class_name SaveHandler

var _savegame
const USER_PATH = "user://%s.tres"

var _filename := "savegame"
## Saveable objects should be added to this group and have save_to(resource) method
@export var save_group := "Saveable"
## Loadable objects should be added to this group and have load_from(resource) method
@export var load_group := "Loadable"

@export var _disable_saving := false
@export_dir var _res_load_dir

var RES_PATH:
	get:
		return _res_load_dir + "/%s.tres"


func init(filename: String, save_game_resource: Resource) -> void:
	_filename = filename
	_savegame = _try_load(filename, save_game_resource)


func disable_saving(disable: bool = true) -> void:
	_disable_saving = disable


func has_save(filename: String) -> bool:
	return has_save_in_user_dir(filename) or has_save_in_res_dir(filename)


static func has_save_in_user_dir(filename: String) -> bool:
	return ResourceLoader.exists(USER_PATH % filename)


func has_save_in_res_dir(filename: String) -> bool:
	var has_file := ResourceLoader.exists(RES_PATH % filename)
	return has_file


func get_savegame() -> Resource:
	return _savegame

func override_savegame(savegame: Resource) -> void:
	_savegame = savegame
	ResourceSaver.save(_savegame, USER_PATH % _filename)

func save_game() -> Resource:
	if _disable_saving:
		return

	var save_nodes = get_tree().get_nodes_in_group(save_group)

	for n in save_nodes:
		n.save_to(_savegame)
	ResourceSaver.save(_savegame, USER_PATH % _filename)
	return _savegame


func _try_load(filename: String, default: Resource) -> Resource:
	if has_save_in_user_dir(_filename):
		return ResourceLoader.load(USER_PATH % filename)
	elif has_save_in_res_dir(_filename):
		return ResourceLoader.load(RES_PATH % filename)
	else:
		return default


func load_game():
	var savegame = _try_load(_filename, null)
	if savegame == null:
		push_error("cannot load a non existent save game: ", _filename)
		return

	var load_nodes = get_tree().get_nodes_in_group(load_group)

	for n in load_nodes:
		n.load_from(_savegame)
	return _savegame


func clear_save() -> void:
	DirAccess.remove_absolute(USER_PATH % _filename)
