@abstract
class_name Topping
extends Resource


@export var name: String
@export var value: int
@export var activation_count: int = 1
@export var wait_time: float = 0.1
@export var icon: CompressedTexture2D
@export var effect_texture: CompressedTexture2D


@abstract
func activate(customer: Customer) -> void
