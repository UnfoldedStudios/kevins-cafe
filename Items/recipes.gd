extends Node

var path := "res://Items/Recipes.cfg"
var config := ConfigFile.new()

var itemList : Dictionary[String,ItemResource]

var resultingItems : Dictionary[String,ItemResource]

func execute_recipe(type : String,inputs : Array,source : Crafter):
	config.load(path)
	var section = config.get_section_keys(type)
	match type:
		"Cooking":
			for id in section:
				var recipe = config.get_value(type,id,{})
				var ingredients = recipe["Ingredients"]
				var result = recipe["Result"]
				var time = recipe["Time"]
				if inputs == ingredients:
					for c in inputs:
						for i in source.Inventory:
							if i[0] == c:
								var idx = source.Inventory.find(i)
								source.Inventory.remove_at(idx)
					await get_tree().create_timer(time).timeout
					source.Inventory.append([result,itemList[result]])
		"Chilling":
			for id in section:
				var recipe = config.get_value(type,id,{})
				var ingredients = recipe["Ingredients"]
				var result = recipe["Result"]
				var time = recipe["Time"]
				if inputs == ingredients:
					for c in inputs:
						for i in source.Inventory:
							if i[0] == c:
								var idx = source.Inventory.find(i)
								source.Inventory.remove_at(idx)
					await get_tree().create_timer(time).timeout
					source.Inventory.append([result,itemList[result]])
		"Cutting":
			for id in section:
				var recipe = config.get_value(type,id,{})
				var ingredients = recipe["Ingredients"]
				var result = recipe["Result"]
				var time = recipe["Time"]
				if inputs == ingredients:
					for c in inputs:
						for i in source.Inventory:
							if i[0] == c:
								var idx = source.Inventory.find(i)
								source.Inventory.remove_at(idx)
					await get_tree().create_timer(time).timeout
					source.Inventory.append([result,itemList[result]])
					
	
func _load_all_items():
	var base = "res://Items/Items/"
	
	for file in DirAccess.get_files_at(base):
		var wname = file.replace(".tres", "")
		var path = base + file
		var item = load(path)
		itemList[wname] = item
	
	config.load(path)
	for section in config.get_sections():
		for id in config.get_section_keys(section):
			var recipe = config.get_value(section,id,{})
			var result = recipe["Result"]
			resultingItems[result] = itemList[result]
			

func _ready():
	_load_all_items()
