# Put this script onto the ColorRect you're using to display the CRT effect
extends Control

@export var subviewport_node: SubViewport

var _forwarding := false

func _ready() -> void:
	show()
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _process(_d) -> void:
	_update_cursor()

func _unhandled_input(event: InputEvent) -> void:
	if _forwarding or get_viewport() == subviewport_node:
		return
	_forwarding = true
	if event is InputEventMouse:
		var e := event.duplicate() as InputEventMouse
		e.position = (e.position - global_position) * Vector2(subviewport_node.size) / size
		event = e
	subviewport_node.push_input(event)
	_forwarding = false

# Copies the cursor shape of whatever control is hovered inside the SubViewport.
func _update_cursor() -> void:
	if not get_global_rect().has_point(get_global_mouse_position()):
		return  # mouse is elsewhere; leave the cursor to the main viewport
	var shape := mouse_default_cursor_shape
	var hovered := subviewport_node.gui_get_hovered_control()
	if hovered and hovered != self:
		shape = hovered.get_cursor_shape(hovered.get_local_mouse_position())
	DisplayServer.cursor_set_shape(shape as DisplayServer.CursorShape)
