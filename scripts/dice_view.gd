class_name DiceView
extends Node2D

signal die_action(die_index: int, slot_index: int)

@export var game_manager: GameManager
@export var die_scene: PackedScene

var _dice: Array[DieView] = []


func _ready() -> void:
	for i in game_manager.dice.quantity:
		var d: DieView = die_scene.instantiate()
		d.position = Vector2(i * 80, 0)
		d.index = i
		d.die_dropped.connect(_on_die_dropped)
		add_child(d)
		_dice.append(d)
	game_manager.roll_changed.connect(_on_roll_changed)
	_on_roll_changed(game_manager.current_roll)


func _on_roll_changed(roll: Array[int]) -> void:
	for i in _dice.size():
		_dice[i].set_face(roll[i] if i < roll.size() else -1)


func _on_die_dropped(die_index: int, slot_index: int) -> void:
	die_action.emit(die_index, slot_index)
