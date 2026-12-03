class_name DamageNumberSpawner
extends Node2D

@export var label_settings : LabelSettings
@export var label_color : Color = Color("FF0000")

func spawn_label(number : int) -> void:
	var new_label : Label = Label.new()
	
	var dollars: int = floori(number/100)
	var cents: int = abs(number%100)
	new_label.text = "+$%d.%02d" % [dollars, cents]
	new_label.label_settings = label_settings.duplicate()
	new_label.z_index = 1000
	new_label.pivot_offset_ratio = Vector2(0.5, 1.0)
	
	new_label.label_settings.font_color = label_color
	
	
	var label_material : CanvasItemMaterial = CanvasItemMaterial.new()
	label_material.light_mode = CanvasItemMaterial.LIGHT_MODE_UNSHADED
	new_label.material = label_material
	
	call_deferred("add_child", new_label)
	await new_label.resized
	new_label.position -= Vector2(new_label.size.x / 2.0, new_label.size.y)
	new_label.position += Vector2(randf_range(-5.0, 5.0), randf_range(-5.0, 5.0))
	
	var target_rise_pos : Vector2 = new_label.position + Vector2(randf_range(-5.0, 5.0), randf_range(-60.0, -40.0))
	var tween_length : float = 0.92
	var label_tween : Tween = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	label_tween.tween_property(new_label, "position", target_rise_pos, tween_length)
	#label_tween.parallel().tween_property(new_label, "scale", Vector2.ONE * 1.35, tween_length)
	label_tween.parallel().tween_property(new_label, "modulate:a", 50.0, tween_length).connect("finished", new_label.queue_free)
