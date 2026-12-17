extends Camera2D

enum ZOOM_TYPE {
	ZOOM_IN,
	ZOOM_OUT
}

const MAX_ZOOM: float = 5.0
const MIN_ZOOM: float = 0.2

const MOVEMENT_SPEED: float = 1.0
const ZOOM_INTENSIFY: float = 1.2

const MOVEMENT_SMOOTH_INTENSIFY: float = 10.0
const ZOOM_SMOOTH_INTENSIFY: float = 20.0

var target_position: Vector2 = self.position
var target_zoom: Vector2 = self.zoom

func _process(delta: float) -> void:

	self.position = lerp(self.position, target_position, clampf(MOVEMENT_SMOOTH_INTENSIFY * delta, 0.0, 1.0))

	self.force_update_scroll()

	var old_mouse_position: Vector2 = get_global_mouse_position()

	self.zoom = lerp(self.zoom, target_zoom, clampf(ZOOM_SMOOTH_INTENSIFY * delta, 0.0, 1.0))

	self.force_update_scroll()

	var new_mouse_position: Vector2 = get_global_mouse_position()

	var travel_compensation: Vector2 = old_mouse_position - new_mouse_position

	target_position += travel_compensation
	self.position += travel_compensation

func _unhandled_input(event: InputEvent) -> void:

	if event is InputEventMouseMotion:

		if Input.is_action_pressed("right_mouse"):

			Input.set_default_cursor_shape(Input.CURSOR_DRAG)

			target_position -= Vector2((event.relative.x / self.zoom.x) * MOVEMENT_SPEED, (event.relative.y / self.zoom.y) * MOVEMENT_SPEED)

		else:

			Input.set_default_cursor_shape(Input.CURSOR_ARROW)

	if event is InputEventMouseButton:

		if event.button_index == MOUSE_BUTTON_WHEEL_UP:

			self.apply_zoom(ZOOM_TYPE.ZOOM_IN)

		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:

			self.apply_zoom(ZOOM_TYPE.ZOOM_OUT)

func apply_zoom(type_zoom: ZOOM_TYPE) -> void:
 
	var quantity_zoom: float

	match(type_zoom):

		ZOOM_TYPE.ZOOM_IN:
			quantity_zoom = clamp(target_zoom.x * ZOOM_INTENSIFY, MIN_ZOOM, MAX_ZOOM)

		ZOOM_TYPE.ZOOM_OUT:

			quantity_zoom = clamp(target_zoom.x * (1 / ZOOM_INTENSIFY), MIN_ZOOM, MAX_ZOOM)

	target_zoom = Vector2(quantity_zoom, quantity_zoom)

