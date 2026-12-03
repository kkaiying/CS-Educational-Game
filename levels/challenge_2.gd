class_name Challenge2

static func create_maze() -> Maze:
	var maze := Maze.new()
	maze.start = Vector2i(6,7)
	maze.finish = Vector2i(2,0)
	maze.width = 9
	maze.height = 8
	maze.walls = [
		Vector2i(3,0),
		Vector2i(1,1), Vector2i(3,1), Vector2i(5,1), Vector2i(6,1), Vector2i(7,1),
		Vector2i(1,2), Vector2i(7,2),
		Vector2i(0,3), Vector2i(1,3), Vector2i(2,3), Vector2i(3,3), Vector2i(5,3), Vector2i(6,3), Vector2i(7,3), Vector2i(8,3),
		Vector2i(5,4),
		Vector2i(1,5), Vector2i(2,5), Vector2i(3,5), Vector2i(5,5), Vector2i(7,5),
		Vector2i(1,6), Vector2i(3,6), Vector2i(7,6),
		Vector2i(3,7), Vector2i(4,7), Vector2i(5,7),
	]
	maze.thorns = {Vector2i(4,3): -10.0}
	maze.stars = [Vector2i(2,6)]
	return maze

static func create_settings() -> LevelSettings:
	var settings := LevelSettings.new()
	settings.max_reward_stickers = 1
	settings.max_one_time_stickers = 2
	settings.max_penalty_stickers = 0
	settings.episodes = 2000
	settings.max_steps = 200
	settings.unlocked = ["bonus", "patience", "step_cost", "curiosity"]
	return settings
