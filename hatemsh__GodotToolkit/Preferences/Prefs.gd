extends Node
const GENERAL_SECTION := "General"

const SAVE_PATH := "user://prefs.cfg"
var _config_file: ConfigFile

func _ready():
	_config_file = ConfigFile.new()

	# Load data from a file.
	var err = _config_file.load(SAVE_PATH)

	#try load old config
	if err != OK:
		printerr("could not load config file")

	_config_file.save(SAVE_PATH)


func get_value(key: String, default_value, section := GENERAL_SECTION):
	return _config_file.get_value(section, key, default_value)


func set_value(key: String, value, section := GENERAL_SECTION) -> void:
	_config_file.set_value(section, key, value)

	# Save it to a file (overwrite if already exists).
	_config_file.save(SAVE_PATH)
