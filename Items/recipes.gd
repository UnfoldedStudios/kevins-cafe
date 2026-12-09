extends Node

var path := "res://Items/Recipes.cfg"
var config := ConfigFile.new()

func execute_recipe(type : String,ingredients : Array):
	config.load(path)
	var section = config.get_section_keys(type)
	match type:
		"Test":
			for recipe in section:
				print(type, " ", ingredients, " ", recipe)
	
