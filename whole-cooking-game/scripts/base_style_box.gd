extends Node2D
class_name UIStyleBox

@export var polygon_wiggle_range : float = 10.0
@export var polygon_wiggle_time : float = 0.25

func _ready() -> void:
	for child in get_children():
		if child is Polygon2D:
			animatePolygon(child, child.polygon)

func animatePolygon(target: Polygon2D, polygon : PackedVector2Array) -> void:
	buildTween(target, polygon)

func buildTween(target : Polygon2D, polygon : PackedVector2Array) -> void:
	var tween := create_tween()
	tween.set_ease(Tween.EASE_OUT_IN)
	tween.finished.connect(_on_finished.bind(target, polygon))
	animateTween(tween, target, polygon)

func _on_finished(target : Polygon2D, polygon : PackedVector2Array) -> void:
	buildTween(target, polygon)

func animateTween(tween : Tween, target : Polygon2D, base_polygon : PackedVector2Array) -> void:
	for i in range(0,5):
		var new_polygon : PackedVector2Array = []
		for vector in base_polygon:
			new_polygon.append(vector + Vector2(randf_range(-polygon_wiggle_range,  polygon_wiggle_range), randf_range(-polygon_wiggle_range,  polygon_wiggle_range)))
		tween.tween_property(target, "polygon", new_polygon, polygon_wiggle_time)
	tween.tween_property(target, "polygon", base_polygon, polygon_wiggle_time)
