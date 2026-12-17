extends Control

signal selection_requested(block: Node)

func _gui_input(event):

	if event is InputEventMouseButton:

		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:

			selection_requested.emit(self)