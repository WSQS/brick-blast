class_name BrickLayout
extends Resource
## BrickLayout — abstract strategy for turning grid config into spawn data.
##
## Subclasses (AsciiLayout today; PolygonLayout and others when needed)
## override build() to produce a uniform list of BrickEntry. main._spawn_bricks
## consumes the result and does not know which layout produced it.
##
## Strategy pattern (D016 decision A): adding a new encoding is a purely
## additive change — one new file, no edits to existing layouts or main.gd.


## Parse the grid config into a list of brick spawn entries.
## Override in a subclass.
func build(_config: BrickGridConfig) -> Array[BrickEntry]:
	assert(false, "BrickLayout.build() must be overridden by subclass")
	return []
