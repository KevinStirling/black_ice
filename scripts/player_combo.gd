class_name PlayerCombo
extends Node2D

@export var slot_scene: PackedScene
@export var game_manager: GameManager
@export var player: Player

var keys: Array[ComboSlot]


func _ready() -> void:
	spawn_combo()
	player.key_combo_changed.connect(set_combo)
	set_combo(player.key_combo)


func set_combo(combo: Array[int]) -> void:
	for i in keys.size():
		keys[i].set_highlight(combo[i] if i < combo.size() else GameManager.ComboColor.BLACK)


func spawn_combo() -> void:
	for i in game_manager.combo_size:
		var slot: ComboSlot = slot_scene.instantiate()
		slot.combo_index = i
		slot.slot_type = slot.SlotType.PLAYER
		add_child(slot)
		slot.position.x = i * 96
		keys.append(slot)
