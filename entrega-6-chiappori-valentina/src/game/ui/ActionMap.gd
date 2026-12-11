@tool
extends PanelContainer

@onready var action_key_label: Label = $"%ActionKeyLabel"
@onready var action_name_label: Label = $"%ActionNameLabel"

@export var action: StringName
@export var action_name: String: set = _set_action_name


func _ready() -> void:
	action_name_label.text = action_name
	if !Engine.is_editor_hint() && InputMap.has_action(action):
		var keys: PackedStringArray = PackedStringArray()
		for event: InputEvent in InputMap.action_get_events(action):
			keys.append(_event_to_text(event))
		action_key_label.text = " / ".join(keys)


func _event_to_text(event: InputEvent) -> String:
	if event is InputEventKey:
		var key_event: InputEventKey = event
		var code: Key = key_event.keycode if key_event.keycode != KEY_NONE else key_event.physical_keycode
		return OS.get_keycode_string(code)
	if event is InputEventMouseButton:
		match (event as InputEventMouseButton).button_index:
			MOUSE_BUTTON_LEFT:
				return "Left click"
			MOUSE_BUTTON_RIGHT:
				return "Right click"
			MOUSE_BUTTON_MIDDLE:
				return "Middle click"
			MOUSE_BUTTON_WHEEL_UP:
				return "Wheel up"
			MOUSE_BUTTON_WHEEL_DOWN:
				return "Wheel down"
	return event.as_text()

func _set_action_name(value: String) -> void:
	action_name = value
	if has_node("%ActionNameLabel"):
		$"%ActionNameLabel".text = value
