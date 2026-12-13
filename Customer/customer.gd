class_name Customer
extends Node2D

enum State {
	Coming,
	Ask,
	Await,
	Recieve,
}

@export var state : State = State.Coming

var textures : Array = [preload("uid://brc2gbwqi6kev"), preload("uid://ka2tc73npiyp"), preload("uid://dhdvq40b0nljj"), preload("uid://x6uqce66aihi"), preload("uid://c7am7appcbu24"), preload("uid://r0v4emm7gjsm")]

var customer_number := 1

var recieved_item : ItemResource
var item_needed : Sprite2D
var speech_bubble : Sprite2D

var door_pos : Vector2

var world : World

var Area : Area2D
var Progress : ProgressBar

var MouseOn : bool
var can_give : bool
var player : Player

var nTimer : int = 60
var nnTimer : int = 60

func _ready():
	nTimer = randi_range(30,60)
	nnTimer = nTimer * 60
	var nSprite := Sprite2D.new()
	nSprite.texture = textures.pick_random()
	add_child(nSprite)

	var speechBubble := Sprite2D.new()
	speechBubble.texture = preload("uid://dj5td1wpt5ccp")
	add_child(speechBubble)
	speechBubble.visible = false
	speechBubble.global_position.y -= 60
	speechBubble.scale *= 0.5
	speech_bubble = speechBubble
	
	var nnSprite := Sprite2D.new()
	nnSprite.texture = Recipes.resultingItems.values().pick_random().Sprite
	add_child(nnSprite)
	nnSprite.visible = false
	nnSprite.global_position.y -= 60
	nnSprite.scale *= 0.5
	item_needed = nnSprite
	
	var nArea := Area2D.new()
	add_child(nArea)
	Area = nArea
	
	var nCollision := CollisionShape2D.new()
	var nShape := RectangleShape2D.new()
	nShape.size = Vector2(40,64)
	nCollision.shape = nShape
	Area.add_child(nCollision)
	
	Area.mouse_entered.connect(_mouse_enter)
	Area.mouse_exited.connect(_mouse_exit)
	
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

func _physics_process(delta):
	match state:
		State.Coming:
			var nPos = (40*customer_number)+84
			global_position = global_position.move_toward(Vector2(nPos,-200),delta * 150)
			if global_position == Vector2(nPos,-200):
				state = State.Ask
		State.Ask:
			item_needed.visible = true
			speech_bubble.visible = true
			state = State.Await
		State.Await:
			Progress.visible = true
			nnTimer -= 1
			Progress.value = nnTimer
			if nnTimer < 1:
				if state == State.Await:
					fail()
		State.Recieve:
			Progress.visible = false
			nnTimer = nTimer * 60
			item_needed.visible = false
			speech_bubble.visible = false
			global_position = global_position.move_toward(door_pos,delta * 150)
			if global_position == door_pos:
				call_deferred("queue_free")
			
func fail():
	world.permanent_count += 1
	world.score = int(world.score * 0.9)
	state = State.Recieve
	
func win():
	world.score += int(Progress.value/2)
	state = State.Recieve
	
func _mouse_enter():
	MouseOn = true
	
func _mouse_exit():
	MouseOn = false

func _unhandled_input(_event):
	if can_give:
		if MouseOn:
			if recieved_item == null:
				if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
					if player.HeldItem != null:
						if player.HeldItem.Sprite == item_needed.texture:
							recieved_item = player.HeldItem
							player.HeldItem = null
							win()
