extends Control

@onready var animation_instance: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	animation_instance.animation_finished.connect(_on_animation_finished)

func _gui_input(event: InputEvent) -> void:

	if event is InputEventMouseMotion:

		Input.set_default_cursor_shape(Input.CURSOR_BDIAGSIZE)

func _on_animation_finished(anim_name: StringName) -> void:
	
	if anim_name == "disappear":

		visible = false;