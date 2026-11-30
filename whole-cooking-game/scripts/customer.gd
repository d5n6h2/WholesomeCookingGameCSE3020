class_name Customer
extends Node2D


@export var order_sprites: Node2D


signal finished


var counter_transition_time: float = 1.0
var receive_order_time: float = 0.25
var payment: int = 0


func move_to_position(new_position: Vector2) -> void:
	if not new_position:
		return
	var tween = create_tween()
	tween.tween_property(self, "global_position", new_position, counter_transition_time).set_trans(Tween.TRANS_BOUNCE)
	order()


func order() -> void:
	if order_sprites:
		order_sprites.show()


func receive_order(item: FoodItem) -> void:
	if order_sprites:
		order_sprites.hide()
	item.reparent(self)
	var tween = create_tween()
	tween.tween_property(item, "global_position", global_position, receive_order_time)
	await tween.finished
	item.hide()
	payment = item.get_value()
	%DamageNumberSpawner.spawn_label(item.get_base_value())
	item.consume(self)


func complete_order() -> void:
	EventBus.order_complete.emit(payment)
	finished.emit(self)


func laxative_explode(amount: int, value: int, wait_time: float) -> void:
	$Sprite2D.texture = load("uid://bluk34xep5vcx")
	for i in amount:
		%FartSprite.show()
		%DamageNumberSpawner.spawn_label(value)
		EventBus.request_sound.emit("explosionsound")
		await get_tree().create_timer(wait_time).timeout
		%FartSprite.hide()


func spicy_explode(amount: int, value: int, wait_time: float) -> void:
	$Sprite2D.texture = load("uid://bluk34xep5vcx")
	for i in amount:
		%FireSprite.show()
		%DamageNumberSpawner.spawn_label(value)
		EventBus.request_sound.emit("explosionsound")
		await get_tree().create_timer(wait_time).timeout
		%FireSprite.hide()
