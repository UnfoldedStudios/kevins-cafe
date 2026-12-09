@tool
class_name Item
extends Area2D

@export var item : ItemResource

var MouseOn : bool
var player : Player

var can_pickup : bool

func refresh():
	if item != null:
		for i in get_children():
			i.call_deferred("queue_free")
		var nSprite := Sprite2D.new()
		nSprite.texture = item.Sprite
		add_child(nSprite)
		
		var nCollision := CollisionShape2D.new()
		var nShape := RectangleShape2D.new()
		nShape.size = Vector2(16,16)
		nCollision.shape = nShape
		add_child(nCollision)
		
		if !mouse_entered.is_connected(mouse_enter):
			mouse_entered.connect(mouse_enter)
			mouse_exited.connect(mouse_exit)
	
func _ready():
	if !Engine.is_editor_hint():
		refresh()
		
func _process(_delta):
	if Engine.is_editor_hint():
		refresh()
		
func mouse_enter():
	MouseOn = true
	
func mouse_exit():
	MouseOn = false
	
func _unhandled_input(event):
	if can_pickup:
		if MouseOn:
			if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
				player.HeldItem = item
				call_deferred("queue_free")
			
	
