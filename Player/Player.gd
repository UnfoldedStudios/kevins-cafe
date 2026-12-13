class_name Player
extends CharacterBody2D

@export var Speed : float = 3
@export var HeldItem : ItemResource

@onready var item_texture = $ItemTexture
@onready var sprite = $PlayerSprite

@onready var no_customer = $NoCustomer
@onready var customer_1 = $Customer1
@onready var customer_2 = $Customer2
@onready var customer_3 = $Customer3
@onready var customer_4 = $Customer4
@onready var customer_5 = $Customer5
@onready var customer_6 = $Customer6
@onready var customer_7 = $Customer7
@onready var customer_8 = $Customer8
@onready var customer_9 = $Customer9
@onready var customer_10 = $Customer10

@onready var score = $Score
@onready var customers = $Customers
@onready var time_left = $TimeLeft

@onready var warning = $ColorRect

var held_item_name : String = ""

var mod_angle : int

func _ready():
	await no_customer.finished
	no_customer.play()
	customer_1.play()
	customer_2.play()
	customer_3.play()
	customer_4.play()
	customer_5.play()
	customer_6.play()
	customer_7.play()
	customer_8.play()
	customer_9.play()
	customer_10.play()
	_ready()

func _physics_process(delta):
	if HeldItem != null:
		item_texture.texture = HeldItem.Sprite
		held_item_name = HeldItem.Name
	else:
		item_texture.texture = null
		held_item_name = ""
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		global_position = global_position.move_toward(get_global_mouse_position(),delta*Speed*100)
		$Node2D.look_at(get_global_mouse_position())
		var angle : float = $Node2D.rotation_degrees
		mod_angle = int(angle) % 360
		if mod_angle < 0:
			mod_angle = 360-abs(mod_angle)
		if mod_angle < 46 or mod_angle > 315:
			sprite.play("side")
			sprite.flip_h = true
		elif mod_angle > 45 and mod_angle < 136:
			sprite.play("down")
			sprite.flip_h = false
		elif mod_angle > 135 and mod_angle < 226:
			sprite.play("side")
			sprite.flip_h = false
		else:
			sprite.play("up")
			sprite.flip_h = false
	else:
		if mod_angle < 46 or mod_angle > 315:
			sprite.play("idleside")
			sprite.flip_h = true
		elif mod_angle > 45 and mod_angle < 136:
			sprite.play("idledown")
			sprite.flip_h = false
		elif mod_angle > 135 and mod_angle < 226:
			sprite.play("idleside")
			sprite.flip_h = false
		else:
			sprite.play("idleup")
			sprite.flip_h = false
	move_and_slide()


func _item_entered(body):
	if body is Item:
		if HeldItem == null:
			body.can_pickup = true
			body.player = self
	if body is Crafter or body is Cabinet:
		body.can_give = true
		body.player = self
	if body is Area2D:
		var cust = body.get_parent()
		if cust is Customer:
			cust.can_give = true
			cust.player = self

func _item_exited(body):
	if body is Item:
		body.can_pickup = false
	if body is Crafter or body is Cabinet:
		body.can_give = false
	if body is Area2D:
		var cust = body.get_parent()
		if cust is Customer:
			cust.can_give = false
