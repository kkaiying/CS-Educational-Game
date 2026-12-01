class_name Challenge1

static func create_maze() -> Maze:
	var maze := Maze.new()
	maze.start = Vector2i(3,6)
	maze.finish = Vector2i(3,0)
	maze.width = 7
	maze.height = 7
	maze.walls = [
		Vector2i(1,1), Vector2i(2,1), Vector2i(4,1), Vector2i(5,1),
		Vector2i(1,2), Vector2i(5,2),
		Vector2i(1,3), Vector2i(5,3),
		Vector2i(1,4), Vector2i(5,4),
		Vector2i(1,5), Vector2i(2,5), Vector2i(4,5), Vector2i(5,5),
	]
	maze.spikes = [
		Vector2i(2,2), Vector2i(4,2),
		Vector2i(2,3), Vector2i(3,3), Vector2i(4,3),
		Vector2i(2,4), Vector2i(4,4),
	]
	return maze

static func create_settings() -> LevelSettings:
	var settings := LevelSettings.new()
	settings.max_reward_stickers = 1
	settings.max_penalty_stickers = 2
	settings.episodes = 3000
	settings.max_steps = 100
	settings.unlocked = ["bonus"]
	return settings
