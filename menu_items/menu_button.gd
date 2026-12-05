extends RigidBody2D

signal button_pressed(button_type: String)

var sprite_texture: Texture2D:
	set(value):
		sprite_texture = value
		if $Sprite2D:
			$Sprite2D.texture = sprite_texture

var button_type: String = ""

func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			button_pressed.emit(button_type)
