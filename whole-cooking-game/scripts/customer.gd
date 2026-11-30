class_name Customer
extends Node2D


@export var order_sprites: Node2D


signal finished


var counter_transition_time: float = 1.0
var receive_order_time: float = 0.25
var payment: int = 0
var base_value: int = 0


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
	base_value = item.get_base_value()
	%DamageNumberSpawner.spawn_label(base_value)
	item.consume(self)


func complete_order() -> void:
	EventBus.order_complete.emit(payment)
	finished.emit(self)


func show_effect_sprite(topping: Topping) -> void:
	if topping.front:
		%FrontSprite.position = Vector2.ZERO
		%FrontSprite.texture = topping.effect_texture
		%FrontSprite.position = topping.position_offset
		%FrontSprite.show()
	else:
		%BackSprite.position = Vector2.ZERO
		%BackSprite.texture = topping.effect_texture
		%BackSprite.position = topping.position_offset
		%BackSprite.show()


func hide_effect_sprites() -> void:
	%FrontSprite.hide()
	%BackSprite.hide()


func perform_effect(topping: Topping) -> void:
	$Sprite2D.texture = load("uid://bluk34xep5vcx")
	var value = base_value
	for i in topping.activation_count:
		show_effect_sprite(topping)
		value *= topping.multiplier
		%DamageNumberSpawner.spawn_label(value)
		EventBus.request_sound.emit("explosionsound")
		await get_tree().create_timer(topping.wait_time).timeout
		hide_effect_sprites()


func spicy_explode(topping: Topping) -> void:
	$Sprite2D.texture = load("uid://bluk34xep5vcx")
	for i in topping.activation_count:
		show_effect_sprite(topping)
		%DamageNumberSpawner.spawn_label(topping.value)
		EventBus.request_sound.emit("explosionsound")
		await get_tree().create_timer(topping.wait_time).timeout
		hide_effect_sprites()
