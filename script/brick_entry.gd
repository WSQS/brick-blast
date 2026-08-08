class_name BrickEntry
extends RefCounted
## BrickEntry — a single brick's spawn data, produced by a BrickLayout.
##
## Transient value: built by layout.build(), consumed by main._spawn_bricks(),
## then discarded. RefCounted (not Resource) because it is never serialized,
## Inspector-edited, or persisted to a .tres — there is no reason to pay for
## Resource's heavier machinery.
##
## This replaces the Array[Dictionary] return shape originally chosen in
## D016 decision I. Promoting to a typed class removes the key-typo risk
## (entry["positon"]) that the Dictionary form only catches at runtime.

var polygon: PackedVector2Array = PackedVector2Array()
var color: Color = Color.WHITE
