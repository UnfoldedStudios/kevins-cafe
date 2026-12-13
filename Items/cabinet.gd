@tool
class_name Cabinet
extends Area2D

@export var texture : Texture2D
@export var collision := Vector2(16,16)
@export var item : ItemResource
@export var item_position : Vector2

var MouseOn : bool
var can_give : bool
var player : Player
					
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
		
		var nnSprite := Sprite2D.new()
		nnSprite.texture = item.Sprite
		nnSprite.scale *= 0.5
		add_child(nnSprite)
		nnSprite.position = item_position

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
			if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
				if player.HeldItem == null:
					player.HeldItem = item
				else:
					if player.HeldItem == item:
						player.HeldItem = null
