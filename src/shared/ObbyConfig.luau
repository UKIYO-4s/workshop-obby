local ObbyConfig = {}

ObbyConfig.COURSE_Y = 60
ObbyConfig.FALL_RESET_Y = 25
ObbyConfig.RESET_HEIGHT = 72

ObbyConfig.StartCFrame = CFrame.new(0, ObbyConfig.RESET_HEIGHT, 0)
ObbyConfig.StartPadPosition = Vector3.new(0, ObbyConfig.COURSE_Y, 0)

ObbyConfig.Platforms = {
	{
		name = "Platform1",
		size = Vector3.new(20, 2, 20),
		position = Vector3.new(0, ObbyConfig.COURSE_Y, -18),
		color = Color3.fromRGB(132, 232, 255),
	},
	{
		name = "Platform2",
		size = Vector3.new(14, 2, 16),
		position = Vector3.new(24, ObbyConfig.COURSE_Y, -30),
		color = Color3.fromRGB(60, 148, 255),
	},
	{
		name = "Platform3",
		size = Vector3.new(28, 2, 8),
		position = Vector3.new(48, ObbyConfig.COURSE_Y, -44),
		color = Color3.fromRGB(36, 72, 170),
	},
	{
		name = "Platform4",
		size = Vector3.new(10, 2, 10),
		position = Vector3.new(24, ObbyConfig.COURSE_Y, -58),
		color = Color3.fromRGB(19, 32, 96),
	},
	{
		name = "Platform5",
		size = Vector3.new(18, 2, 14),
		position = Vector3.new(10, ObbyConfig.COURSE_Y, -68),
		color = Color3.fromRGB(10, 12, 22),
	},
}

ObbyConfig.GoalPlatform = {
	name = "GoalPlatform",
	size = Vector3.new(22, 2, 22),
	position = Vector3.new(10, ObbyConfig.COURSE_Y, -92),
	color = Color3.fromRGB(255, 234, 92),
}

ObbyConfig.Star = {
	position = Vector3.new(10, ObbyConfig.COURSE_Y + 6, -92),
	rotationSpeed = math.rad(120),
	bobAmplitude = 0.75,
	bobSpeed = 2.6,
}

return ObbyConfig
