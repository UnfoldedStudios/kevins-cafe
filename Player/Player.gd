class_name Player
extends CharacterBody2D

@export var Speed : float = 1.5
@export var HeldItem : ItemResource

@onready var item_texture = $ItemTexture
@onready var sprite = $PlayerSprite

var held_item_name : String = ""

func _physics_process(delta):
	if HeldItem != null:
		item_texture.texture = HeldItem.Sprite
		held_item_name = HeldItem.Name
	else:
		item_texture.texture = null
		held_item_name = ""
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		global_position = global_position.move_toward(get_global_mouse_position(),delta*Speed*100)
	move_and_slide()


func _item_entered(body):
	if body is Item:
		body.can_pickup = true
		body.player = self
	if body is Crafter:
		body.can_give = true
		body.player = self


func _item_exited(body):
	if body is Item:
		body.can_pickup = false
	if body is Crafter:
		body.can_give = false
