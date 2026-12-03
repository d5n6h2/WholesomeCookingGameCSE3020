extends Node

var scene_controller:= SceneController.new()

@export var world_2d : Node2D
@export var gui : Control


func _ready() -> void:
	initialize_scene_controller()
	scene_controller.change_gui_scene(&"uid://bl7fp0how1vc0")
	EventBus.start.connect(start)


func initialize_scene_controller() -> void:
	if not scene_controller:
		print(&"game_controller: Error: scene_controller object empty. Cannot initialize scene controller.")
		return
	if world_2d:
		scene_controller.world_2d = world_2d
	if gui:
		scene_controller.gui = gui


func start() -> void:
	scene_controller.change_world_2d_scene(&"uid://rdbhb0rns6fp") # uid of level 1
	if scene_controller.current_world_2d is Level:
		scene_controller.current_world_2d.customer_satisfied.connect(reset)
	scene_controller.change_gui_scene(&"uid://bqrymejl0bhfr")
	EventBus.order_complete.connect(_on_order_complete)
	$Timer.timeout.connect(_on_timer_timeout)
	$Timer.start()


func reset() -> void:
	%InputController.freeze = false
	$Timer.start()


func _on_order_complete(payment: int) -> void:
	Global.money += payment


func _on_timer_timeout() -> void:
	%InputController.freeze = true
	if scene_controller.current_world_2d is Level:
		scene_controller.current_world_2d._on_timer_finished()
