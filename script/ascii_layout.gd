class_name AsciiLayout
extends BrickLayout
## AsciiLayout — arranges bricks in a regular row/column grid.
##
## Produces positions relative to the grid's left edge (x starts at 0).
## main._spawn_bricks offsets x by start_x to horizontally center the grid
## against the playfield — the layout itself knows nothing about the screen.


func build(config: BrickGridConfig) -> Array[BrickEntry]:
	var cols: int = config.cols
	var brick_w: float = config.brick_w
	var gap: float = config.gap
	var result: Array[BrickEntry] = []
	for row in range(config.rows):
		for col in range(cols):
			var entry := BrickEntry.new()
			entry.color = config.colors[row % config.colors.size()]
			# Rectangle as a 4-vertex polygon, in grid-local absolute coords
			# (origin at the grid's top-left corner). The center this produced
			# in R2 was (col*(w+gap)+w/2, margin_top+row*(h+gap)+h/2); these
			# vertices are exactly that center ± (w/2, h/2).
			var x: float = col * (brick_w + gap)
			var y: float = config.margin_top + row * (config.brick_h + gap)
			entry.polygon = PackedVector2Array(
				[
					Vector2(x, y),
					Vector2(x + brick_w, y),
					Vector2(x + brick_w, y + config.brick_h),
					Vector2(x, y + config.brick_h),
				]
			)
			result.append(entry)
	return result
