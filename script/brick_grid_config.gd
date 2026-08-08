class_name BrickGridConfig
extends Resource
## BrickGridConfig — grid geometry + row colors for the brick spawn layout.
##
## Extracted from main.gd's hardcoded constants so the grid shape is data-driven.
## This is a transient intermediate type: later refactors fold its geometry into
## AsciiLayout and its colors into BrickSpec.

@export var cols: int = 8
@export var rows: int = 5
@export var brick_w: float = 52.0
@export var brick_h: float = 22.0
@export var gap: float = 4.0
@export var margin_top: float = 80.0
@export var colors: Array[Color] = [
	Color("e94560"),
	Color("f5a623"),
	Color("16c79a"),
	Color("0f3460"),
	Color("7c3aed"),
]
