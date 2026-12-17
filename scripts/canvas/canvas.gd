extends Node2D
class_name Canvas

@export var background_color: Color = Color.html("#2a2b2a")

var block_scene: PackedScene = preload("res://scenes/block_prototype.tscn")

@onready var add_indicator_instance: Control = $AddIndicator

var blocks_number: int = 0 #placeholder

func _ready() -> void:

	change_background_color(background_color)

	create_block(Vector2(200, 200))
	create_block(Vector2(400, 400))

func _unhandled_input(event: InputEvent) -> void:

	if event is InputEventMouseButton:

		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:

			var mouse_world_position: Vector2 = get_global_mouse_position()

			add_indicator_instance.position = mouse_world_position

			add_indicator_instance.visible = true
			add_indicator_instance.animation_instance.play("appear")


			print("CLIQUE VAZIO")

func change_background_color(color: Color) -> void:
		
		background_color = color
		RenderingServer.set_default_clear_color(background_color)

func create_block(block_position: Vector2) -> void:

	var block_instance: Control = block_scene.instantiate()

	block_instance.position = block_position
	block_instance.name = "Block" + str(blocks_number)

	blocks_number += 1

	block_instance.selection_requested.connect(_on_block_selection_requested)
	add_child(block_instance)

func _on_block_selection_requested(block: Node) -> void:

	print("CLICOU")
	print(block)
