class_name CustomerSpawner
extends Node2D

@export var world : World

@onready var timer = $Timer

var timer_has_started : bool

var customer_timer : float = 20

func _physics_process(delta):
	if world.customer_count < 11:
		if !timer_has_started:
			timer.start(customer_timer)
			timer_has_started = true
			await timer.timeout
			customer_timer -= 0.25
			customer_timer = clampf(customer_timer,5,20)
			timer_has_started = false
			var customer = Customer.new()
			customer.world = world
			world.add_child(customer)
			customer.door_pos = global_position
			customer.customer_number = world.customer_count_no_perm
			customer.global_position = global_position
			world.customer_play()
