class_name ComboSlot
extends Node2D

# differentiate if the slot is for the master combo or the players combo guess
enum SlotType {
	PLAYER,
	COMBO,
}

@export var slot_type: SlotType

var combo_index: int

@onready var _sprite: Sprite2D = %Sprite2D


func set_highlight(on: bool) -> void:
	_sprite.self_modulate = Color.ALICE_BLUE if on else Color.BLACK
