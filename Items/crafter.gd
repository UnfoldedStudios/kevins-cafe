@tool
class_name Crafter
extends Area2D

@export_group("Body")
@export var texture : Texture2D
@export var collision := Vector2(16,16)
@export_group("Recipe")
@export var RecipeType : String 
@export var Slots : int = 1

var Inventory : Array[Array]

var MouseOn : bool
var can_give : bool
var player : Player

var Crafting : bool

var prevInventory : Array[Array]

var Progress : ProgressBar
@export var world : World

var nTimer : int = 60
var nnTimer : int = 60

func _physics_process(delta):
	if !Engine.is_editor_hint():
		if !Inventory.is_empty():
			if prevInventory != Inventory:
				prevInventory = Inventory
				for i in Inventory:
					Recipes.execute_recipe(RecipeType,[i[0]],self)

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
	var nProgress = ProgressBar.new()
	nProgress.show_percentage = false
	nProgress.fill_mode = Progress.FILL_BOTTOM_TO_TOP
	nProgress.add_theme_stylebox_override("background",world.progress_bar.get_theme_stylebox("background"))
	nProgress.add_theme_stylebox_override("fill",world.progress_bar.get_theme_stylebox("fill"))
	nProgress.size = world.progress_bar.size
	nProgress.scale *= 0.5
	nProgress.min_value = 0
	nProgress.max_value = nnTimer
	nProgress.value = nnTimer
	add_child(nProgress)
	Progress = nProgress
	Progress.visible = false
	Progress.global_position.y -= 60
	Progress.global_position.x -= 30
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
	if !Crafting:
		if can_give:
			if MouseOn:
				if Inventory.is_empty():
					if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
						if player.HeldItem != null:
							var itemID : String = Recipes.itemList.find_key(player.HeldItem)
							Inventory.append([itemID,player.HeldItem])
							player.HeldItem = null
				else:
					if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
						if player.HeldItem == null:
							player.HeldItem = Inventory[0][1]
							Inventory.remove_at(0)
						else:
							Inventory.append([Recipes.itemList.find_key(player.HeldItem),player.HeldItem])
							player.HeldItem = Inventory[0][1]
							Inventory.remove_at(0)
