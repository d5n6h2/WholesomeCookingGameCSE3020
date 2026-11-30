extends MeshInstance2D


@export var level: Node2D
@export var interactable: Interactable



func _ready() -> void:
	if not interactable:
		return
	interactable.interact = _on_interact


func _on_interact(actor: Actor) -> void:
	if not actor.held_item:
		return
	if not level.current_customer:
		return
	actor.give_order(level.current_customer)
