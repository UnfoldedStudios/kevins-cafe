extends Node

var path := "res://Items/Recipes.cfg"
var config := ConfigFile.new()

var itemList : Dictionary

func execute_recipe(type : String,inputs : Array,source : Crafter):
	config.load(path)
	var section = config.get_section_keys(type)
	match type:
		"Test":
			for id in section:
				var recipe = config.get_value(type,id,{})
				var ingredients = recipe["Ingredients"]
				var result = recipe["Result"]
				var time = recipe["Time"]
				if inputs == ingredients:
					await get_tree().create_timer(time).timeout
					for i in inputs:
						var idx = source.Inventory.find(i)
						source.Inventory.remove_at(idx)
					source.Inventory.append(result)
					print(result)
					
					
	
func _load_all_items():
	var base = "res://Items/Items/"
	
	for file in DirAccess.get_files_at(base):
		var wname = file.replace(".tres", "")
		var path = base + file
		var item = load(path)
		itemList[item.Name] = wname

func _ready():
	_load_all_items()
