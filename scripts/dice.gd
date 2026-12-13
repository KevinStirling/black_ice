class_name Dice
extends Node

enum Face {
	PEEK,
	SWAP,
	SET,
	RESET,
	COPY,
	WILD,
}

@export var faces: Array[DieFace]
@export var quantity: int = 3

var _face_registry: Dictionary[Face, DieFace] = { }


static func format_faces(a_faces: Array[int]) -> String:
	var parts: PackedStringArray = []
	for face in a_faces:
		if face < 0 or face >= Face.size():
			parts.append("INVALID")
		else:
			parts.append(Face.keys()[face])

	return " ".join(parts)


func _ready() -> void:
	for f in faces:
		_face_registry[f.face] = f


func get_face(face: Face) -> DieFace:
	assert(_face_registry.has(face), "No DieFace for %s " % Face.keys()[face])
	return _face_registry[face]


func roll() -> Array[int]:
	var result: Array[int] = []
	for i in quantity:
		result.append(Face.values().pick_random())

	return result
