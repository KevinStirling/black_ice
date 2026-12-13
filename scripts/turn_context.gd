class_name TurnContext
extends Resource

var acting_player: Player
var opponent_player: Player
var slot_index: int
var action: DieFace
var _manager: GameManager


func _init(
	manager: GameManager,
	acting: Player,
	opponent: Player,
	turn_action: DieFace,
	action_slot: int,
) -> void:
	_manager = manager
	acting_player = acting
	opponent_player = opponent
	action = turn_action
	slot_index = action_slot
