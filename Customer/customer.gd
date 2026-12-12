class_name Customer
extends Node2D

enum State {
	Coming,
	Ask,
	Await,
	Recieve,
}

@export var state : State = State.Coming

var textures : Array = [preload("uid://brc2gbwqi6kev"), preload("uid://ka2tc73npiyp"), preload("uid://dhdvq40b0nljj"), preload("uid://x6uqce66aihi"), preload("uid://c7am7appcbu24"), preload("uid://r0v4emm7gjsm"), preload("uid://b5mjb5gq3676b")]

var customer_number := 1

func _ready():
	var nSprite := Sprite2D.new()
	nSprite.texture = textures.pick_random()
	add_child(nSprite)

func _physics_process(delta):
	match state:
		State.Coming:
			global_position = global_position.move_toward(Vector2(40*customer_number,-100),delta * 150)
