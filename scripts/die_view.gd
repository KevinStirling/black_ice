class_name DieView
extends Node2D

signal die_dropped(die_index: int, slot_index: int)

var index: int
var face: Dice.Face
var _dragging: bool = false
var _colliding_slot: ComboSlot
var _home: Vector2


func _ready() -> void:
	%Handle.connect("button_down", _on_button_down)
	%Handle.connect("button_up", _on_button_up)
	%ActionArea.connect("area_entered", _on_area_entered)
	%ActionArea.connect("area_exited", _on_area_exited)
	_home = position


func _process(_delta: float) -> void:
	drag()


func set_face(f: int) -> void:
	face = f as Dice.Face
	%Label.text = Dice.format_faces([f])
	modulate.a = 1.0 if f >= 0 else 0.3


func drag():
	if not _dragging:
		return
	global_position = get_global_mouse_position()


func release_slot() -> void:
	if _colliding_slot == null:
		return
	_colliding_slot.set_highlight(false)
	_colliding_slot = null


func _on_button_down() -> void:
	_dragging = true


func _on_button_up() -> void:
	if not _dragging:
		return
	_dragging = false
	var target = _colliding_slot
	release_slot()
	position = _home
	if target != null:
		die_dropped.emit(index, target.combo_index)


func _on_area_entered(area: Area2D) -> void:
	var slot := area.get_parent() as ComboSlot
	if slot == null:
		return
	_colliding_slot = area.get_parent()
	_colliding_slot.set_highlight(true)


func _on_area_exited(area: Area2D) -> void:
	if area.get_parent() != _colliding_slot:
		return
	release_slot()
