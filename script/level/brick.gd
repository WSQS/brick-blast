extends StaticBody2D
## Brick — destructible block. Emits destroyed signal.
##
## Bricks are configured via configure(spec, polygon) which sets up the
## visual (Polygon2D), collision (ConvexPolygonShape2D), color, hp, and
## behaviors. For backwards compatibility with existing scenes/tests, a
## default ColorRect + RectangleShape2D is preserved until configure() is
## called.

signal destroyed

@export var color: Color = Color("e94560"):
	set(v):
		color = v
		if has_node("ColorRect"):
			($ColorRect as ColorRect).color = color

var spec: BrickSpec
var polygon: PackedVector2Array = PackedVector2Array()
var hp: int = 1
var _destroyed: bool = false


func _ready() -> void:
	# Apply the default color to the ColorRect if it exists (scene-placed brick).
	if has_node("ColorRect"):
		($ColorRect as ColorRect).color = color


## Configure this brick from a BrickSpec and a polygon (local-space vertices).
## Rebuilds the visual and collision nodes to match the polygon.
func configure(s: BrickSpec, poly: PackedVector2Array) -> void:
	spec = s
	polygon = poly
	hp = s.hp
	color = s.color
	_rebuild_visual()
	_rebuild_collision()


## Trigger on_spawn lifecycle hooks. Call after configure() and add_child().
func trigger_on_spawn(context: Node) -> void:
	if spec:
		for b in spec.behaviors:
			b.on_spawn(self, context)


## Called when the ball hits this brick without pierce. Applies 1 damage.
func on_hit(ball: Node, context: Node) -> void:
	apply_damage(1, ball, context)


## Apply `amount` damage (pierce exchange may be > 1). Triggers on_hit behaviors
## once, then on_destroy + destroy when hp reaches 0. Returns true if destroyed.
func apply_damage(amount: int, ball: Node, context: Node) -> bool:
	if _destroyed or amount <= 0:
		return _destroyed
	hp -= amount
	if spec:
		for b in spec.behaviors:
			if b.on_hit(self, ball, context):
				break  # behavior consumed the hit; skip remaining
	if hp <= 0:
		_trigger_on_destroy(context)
	return _destroyed


## Apply damage without triggering on_hit behaviors. Used after pierce exchange
## to apply bounce damage without double-triggering behaviors.
func apply_raw_damage(amount: int, context: Node) -> void:
	if _destroyed or amount <= 0:
		return
	hp -= amount
	if hp <= 0:
		_trigger_on_destroy(context)


func _trigger_on_destroy(context: Node) -> void:
	if spec:
		for b in spec.behaviors:
			b.on_destroy(self, context)
	destroy()


func destroy() -> void:
	if _destroyed:
		return
	_destroyed = true
	destroyed.emit()
	queue_free()


func _rebuild_visual() -> void:
	if polygon.size() < 3:
		if has_node("Polygon2D"):
			($Polygon2D as Polygon2D).visible = false
		if has_node("ColorRect"):
			($ColorRect as ColorRect).visible = true
		return
	# Hide the default ColorRect, show a Polygon2D
	if has_node("ColorRect"):
		($ColorRect as ColorRect).visible = false
	var poly_node: Polygon2D
	if has_node("Polygon2D"):
		poly_node = $Polygon2D
		poly_node.visible = true
	else:
		poly_node = Polygon2D.new()
		poly_node.name = "Polygon2D"
		add_child(poly_node)
	poly_node.polygon = polygon
	poly_node.color = color


func _rebuild_collision() -> void:
	if polygon.size() < 3:
		if (
			has_node("CollisionShape2D")
			and ($CollisionShape2D as CollisionShape2D).shape is ConvexPolygonShape2D
		):
			var rect := RectangleShape2D.new()
			if has_node("ColorRect"):
				rect.size = ($ColorRect as ColorRect).size
			($CollisionShape2D as CollisionShape2D).shape = rect
		return
	var shape := ConvexPolygonShape2D.new()
	shape.points = polygon
	var col: CollisionShape2D
	if has_node("CollisionShape2D"):
		col = $CollisionShape2D
	else:
		col = CollisionShape2D.new()
		col.name = "CollisionShape2D"
		add_child(col)
	col.shape = shape
