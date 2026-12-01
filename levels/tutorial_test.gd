class_name TutorialTest

# Test version of the tutorial: instead of hard-coded moves, the demo comes from a real training run.
# The seed makes the "random" moves the same every time, so the demo never changes
# unless SEED, KEEP, the maze, the settings or the training code change.
const SEED := 1
const KEEP := [1, 5, 10, 20, 100, 5000]      # which practice runs to show, in order

static func create_maze() -> Maze:
	return Tutorial.create_maze()

static func create_settings() -> LevelSettings:
	return Tutorial.create_settings()
