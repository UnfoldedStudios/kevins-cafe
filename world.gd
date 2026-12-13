class_name World
extends Node2D

@export var player : Player

var customer_count : int = 0

var customer_count_no_perm : int = 0
var permanent_count : int = 0

var music_off : int = -80
var music_on : int = -10

var is_11 : bool

var timer11 : int = 60
var ntimer : int = 60

var score : int

var scoreTimer : int = 60
var nscoreTimer : int = 60

@export var progress_bar : ProgressBar

func _ready():
	nscoreTimer = scoreTimer
	customer_play()

func customer_play():
	match customer_count:
		1:
			player.customer_1.volume_db = music_on
			player.customer_2.volume_db = music_off
		2:
			player.customer_1.volume_db = music_off
			player.customer_2.volume_db = music_on
			player.customer_3.volume_db = music_off
		3:
			player.customer_2.volume_db = music_off
			player.customer_3.volume_db = music_on
			player.customer_4.volume_db = music_off
		4:
			player.customer_3.volume_db = music_off
			player.customer_4.volume_db = music_on
			player.customer_5.volume_db = music_off
		5:
			player.customer_4.volume_db = music_off
			player.customer_5.volume_db = music_on
			player.customer_6.volume_db = music_off
		6:
			player.customer_5.volume_db = music_off
			player.customer_6.volume_db = music_on
			player.customer_7.volume_db = music_off
		7:
			player.customer_6.volume_db = music_off
			player.customer_7.volume_db = music_on
			player.customer_8.volume_db = music_off
		8:
			player.customer_7.volume_db = music_off
			player.customer_8.volume_db = music_on
			player.customer_9.volume_db = music_off
		9:
			player.customer_8.volume_db = music_off
			player.customer_9.volume_db = music_on
			player.customer_10.volume_db = music_off
		10:
			player.customer_9.volume_db = music_off
			player.customer_10.volume_db = music_on
			
func _physics_process(_delta):
	customer_count = 0
	customer_count_no_perm = 0
	for i in get_children():
		if i is Customer:
			customer_count += 1
			customer_count_no_perm += 1
	customer_count += permanent_count
	if customer_count > 10:
		is_11 = true
	else:
		is_11 = false
	player.score.text = "Score: " + str(score)
	if permanent_count > 0:
		player.customers.text = "Customers: " + str(customer_count_no_perm) + " + " + str(permanent_count)
	else:
		player.customers.text = "Customers: " + str(customer_count_no_perm)
	nscoreTimer -= 1
	
	if nscoreTimer < 1:
		score += 1
		nscoreTimer = scoreTimer
	
	if is_11:
		player.time_left.visible = true
		player.warning.visible = true
		ntimer -= 1
		player.time_left.text = str(int(ntimer / 60.0))
		if ntimer < 1:
			Config.save_options("Score","lastscore",score)
			Music.play()
			get_tree().change_scene_to_file("res://Scenes/EndScreen.tscn")
	else:
		player.warning.visible = false
		player.time_left.visible = false
		ntimer = timer11 * 60
		
			
		
