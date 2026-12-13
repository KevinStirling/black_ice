class_name GameContainer
extends Node2D

@onready var _game_manager: GameManager = %GameManager
@onready var _dice_view: DiceView = %DiceView


func _ready() -> void:
	_dice_view.die_action.connect(_game_manager.perform_action)
	_game_manager.start_game()
