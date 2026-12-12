class_name World
extends Node2D

@export var player : Player

var customer_count : int = 0

var music_off : int = -80
var music_on : int = -10

func _ready():
	customer_play()

func customer_play():
	customer_count = 0
	for i in get_children():
		if i is Customer:
			customer_count += 1
	match customer_count:
		1:
			player.customer_1.volume_db = music_on
		2:
			player.customer_1.volume_db = music_off
			player.customer_2.volume_db = music_on
		3:
			player.customer_2.volume_db = music_off
			player.customer_3.volume_db = music_on
		4:
			player.customer_3.volume_db = music_off
			player.customer_4.volume_db = music_on
		5:
			player.customer_4.volume_db = music_off
			player.customer_5.volume_db = music_on
		6:
			player.customer_5.volume_db = music_off
			player.customer_6.volume_db = music_on
		7:
			player.customer_6.volume_db = music_off
			player.customer_7.volume_db = music_on
		8:
			player.customer_7.volume_db = music_off
			player.customer_8.volume_db = music_on
		9:
			player.customer_8.volume_db = music_off
			player.customer_9.volume_db = music_on
		10:
			player.customer_9.volume_db = music_off
			player.customer_10.volume_db = music_on
			
		
