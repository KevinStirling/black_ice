class_name ComboSlot
extends Node2D

var combo_index: int

@onready var _sprite: Sprite2D = %Sprite2D


func set_highlight(on: bool) -> void:
	_sprite.self_modulate = Color.ALICE_BLUE if on else Color.BLACK
