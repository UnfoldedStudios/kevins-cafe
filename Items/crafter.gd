@tool
class_name Crafter
extends Area2D

@export_group("Body")
@export var texture : Texture2D
@export var collision := Vector2(16,16)
@export_group("Recipe")
@export var RecipeType : String 
@export var Slots : int = 1
@export var combining : bool

var Inventory : Array[String]

var MouseOn : bool
var can_give : bool
var player : Player

func _physics_process(delta):
	if !Engine.is_editor_hint():
		if !Inventory.is_empty():
			match combining:
				false:
					for i in Inventory:
						Recipes.execute_recipe(RecipeType,[i],self)
				true:
					Recipes.execute_recipe(RecipeType,Inventory,self)

func refresh():
	if texture != null:
		for i in get_children():
			i.call_deferred("queue_free")
		var nSprite := Sprite2D.new()
		nSprite.texture = texture
		add_child(nSprite)
		
		var nCollision := CollisionShape2D.new()
		var nShape := RectangleShape2D.new()
		nShape.size = collision
		nCollision.shape = nShape
		add_child(nCollision)
	
func _ready():
	if !Engine.is_editor_hint():
		refresh()
		
func _process(_delta):
	if Engine.is_editor_hint():
		refresh()
		
func _mouse_enter():
	MouseOn = true
	
func _mouse_exit():
	MouseOn = false
	
func _unhandled_input(event):
	if can_give:
		if MouseOn:
			if player.HeldItem != null:
				if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
					var itemID : String = Recipes.itemList[player.HeldItem.Name]
					Inventory.append(itemID)
					player.HeldItem = null
