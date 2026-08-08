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
			entry.position = Vector2(
				col * (brick_w + gap) + brick_w / 2.0,
				config.margin_top + row * (config.brick_h + gap) + config.brick_h / 2.0
			)
			result.append(entry)
	return result
