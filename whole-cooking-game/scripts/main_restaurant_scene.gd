class_name Level
extends Node2D


@onready var customer_scene: PackedScene = preload("uid://bfgrf7cq8itvi")
@export var customer_spawn_point: Node2D
@export var customer_order_point: Node2D
@export var camera: Camera2D
@export var actor_one: Actor
@export var actor_two: Actor

var current_customer: Customer 


signal customer_satisfied


func _ready() -> void:
	create_customer()


func create_customer() -> void:
	var new_customer: Customer = instantiate_customer()
	current_customer = new_customer
	new_customer.global_position = customer_spawn_point.global_position
	#new_customer.finished.connect(_on_customer_finished)
	new_customer.move_to_position(customer_order_point.global_position)
	await get_tree().create_timer(new_customer.counter_transition_time).timeout


func instantiate_customer() -> Customer:
	var new_customer: Customer = customer_scene.instantiate()
	add_child(new_customer)
	return new_customer


func _on_timer_finished() -> void:
	var tween = create_tween()
	tween.tween_property(camera, "global_position", current_customer.global_position, 1.0).set_ease(Tween.EASE_OUT_IN)
	actor_one.prepare_order($ActorOneOrderPoint.global_position)
	actor_two.prepare_order($ActorTwoOrderPoint.global_position)
	tween.finished.connect(feed_customer)


func feed_customer() -> void:
	if not actor_one.held_item and not actor_two.held_item:
		EventBus.request_sound.emit("SadTrumpetSound")
		await get_tree().create_timer(2.0).timeout
		_on_customer_satisfied(current_customer)
		return
	
	var feed_waiting_time: float = 0.5
	await get_tree().create_timer(feed_waiting_time).timeout
	if actor_one.held_item:
		actor_one.give_order(current_customer)
		await current_customer.finished
	if actor_two.held_item:
		actor_two.give_order(current_customer)
		await current_customer.finished
	_on_customer_satisfied(current_customer)


func _on_customer_satisfied(customer: Customer) -> void:
	customer.queue_free()
	current_customer = null
	create_customer()
	
	var tween = create_tween()
	tween.tween_property(camera, "global_position", Vector2.ZERO, 1.0).set_ease(Tween.EASE_OUT_IN)
	await tween.finished
	customer_satisfied.emit()
