class_name DieFace
extends Resource

@export var face: Dice.Face
@export var display_name: String
@export var needs_target: bool


func apply(ctx: TurnContext):
	print_debug(ctx)
	print(ctx.action)
