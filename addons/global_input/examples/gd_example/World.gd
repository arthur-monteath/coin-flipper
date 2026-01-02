extends Control

@onready var setter: Control = %Setter
@onready var flipper: Control = %Flipper
var waiting_for_rebind: bool = true
@onready var polygon: Polygon2D = $Polygon2D

func _unhandled_input(event: InputEvent) -> void:
	if !waiting_for_rebind: return
	
	if event is InputEventKey and event.pressed and not event.echo:
		setter.hide()
		flipper.show()
		rebind_action("roll", event)
		waiting_for_rebind = false


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("roll"):
		flipper.visible = !flipper.visible


func rebind_action(action: String, event: InputEventKey):
	InputMap.action_erase_events(action)
	InputMap.action_add_event(action, event)
