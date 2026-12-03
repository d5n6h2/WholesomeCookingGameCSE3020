@abstract
class_name Topping
extends Resource


@export var name: String
@export var multiplier: float = 1.0
@export var activation_count: int = 1
@export var wait_time: float = 1.0
@export_group("Visualization")
@export var icon: CompressedTexture2D
@export var effect_texture: CompressedTexture2D
@export var position_offset:= Vector2.ZERO
@export var front: bool = false
@export_group("Sounds")
@export var sounds: Array[String] = []


@abstract
func activate(customer: Customer) -> void
