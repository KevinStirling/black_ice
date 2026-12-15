class_name PlayerCombo
extends Node2D

@export var slot_scene: PackedScene
@export var game_manager: GameManager

# stores the players guess at the combo
var key: Array[int] = []:
	set(value):
		key = value


func spawn_combo() -> void:
	for i in game_manager.combo_size:
		var slot: ComboSlot = slot_scene.instantiate()
		slot.combo_index = i
		slot.slot_type = slot.SlotType.PLAYER
		add_child(slot)
		slot.position.x = i * 96


func reset_combo() -> void:
	for i in key:
		i = 0
