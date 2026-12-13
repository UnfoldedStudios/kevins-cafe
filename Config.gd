extends Node

var config : ConfigFile = ConfigFile.new()

var opath := "user://options.cfg"

var options : Dictionary

signal options_loaded

signal options_saved

func save_options(category : String, key : String, value : Variant):
	config.load(opath)
	config.set_value(category,key,value)
	config.save(opath)
	options_saved.emit()
	
	
func load_options():
	config.load(opath)
	options_loaded.emit()
	
func _ready():
	load_options()


func load_config():
	var result = config.load(opath)
	return result

func get_options(category : String, key : String):
	config.load(opath)
	return config.get_value(category,key)
	
func get_options_default(category : String, key : String, default : Variant):
	config.load(opath)
	return config.get_value(category,key,default)
	
	
func test_options(category : String, key : String, value : Variant):
	config.load(opath)
	if config.get_value(category,key) == value:
		return true
	return false
