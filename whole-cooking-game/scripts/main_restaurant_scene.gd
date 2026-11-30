extends Node2D


@onready var customer_scene: PackedScene = preload("uid://bfgrf7cq8itvi")
@export var customer_spawn_point: Node2D
@export var customer_order_point: Node2D


var current_customer: Customer 


func _ready() -> void:
	create_customer()


func create_customer() -> void:
	var new_customer: Customer = instantiate_customer()
	current_customer = new_customer
	new_customer.global_position = customer_spawn_point.global_position
	new_customer.finished.connect(_on_customer_finished)
	new_customer.move_to_position(customer_order_point.global_position)
	await get_tree().create_timer(new_customer.counter_transition_time).timeout


func instantiate_customer() -> Customer:
	var new_customer: Customer = customer_scene.instantiate()
	add_child(new_customer)
	return new_customer


func _on_customer_finished(customer: Customer) -> void:
	customer.queue_free()
	current_customer = null
	create_customer()
