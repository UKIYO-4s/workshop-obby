local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Shared = require(ReplicatedStorage:WaitForChild("WorkshopObbyShared"))
local ObbyConfig = Shared.ObbyConfig

local OBSTACLE_FOLDER_NAME = "WorkshopObby"
local COMPLETION_ATTR = "WorkshopObbyCompleted"

local function newPart(props)
	local part = Instance.new("Part")
	part.Name = props.name
	part.Anchored = true
	part.CanCollide = props.canCollide ~= false
	part.Material = props.material or Enum.Material.SmoothPlastic
	part.Color = props.color or Color3.fromRGB(255, 255, 255)
	part.Size = props.size
	part.CFrame = props.cframe or CFrame.new(props.position)
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth
	part.Parent = props.parent
	return part
end

local function createTextGui(parent, text, color, studsOffset)
	local gui = Instance.new("BillboardGui")
	gui.Name = "Label"
	gui.Size = UDim2.fromOffset(180, 46)
	gui.StudsOffset = studsOffset or Vector3.new(0, 4, 0)
	gui.AlwaysOnTop = true
	gui.LightInfluence = 0
	gui.Parent = parent

	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.FredokaOne
	label.TextScaled = true
	label.TextColor3 = color
	label.TextStrokeTransparency = 0
	label.TextStrokeColor3 = Color3.fromRGB(15, 18, 28)
	label.Text = text
	label.Parent = gui
end

local function ensureRoot()
	local existing = Workspace:FindFirstChild(OBSTACLE_FOLDER_NAME)
	if existing then
		existing:Destroy()
	end

	local root = Instance.new("Folder")
	root.Name = OBSTACLE_FOLDER_NAME
	root.Parent = Workspace
	return root
end

local function createStartArea(root)
	local startPad = newPart({
		parent = root,
		name = "StartPad",
		size = Vector3.new(24, 1, 24),
		position = ObbyConfig.StartPadPosition,
		color = Color3.fromRGB(48, 55, 70),
		material = Enum.Material.Slate,
	})

	local spawn = Instance.new("SpawnLocation")
	spawn.Name = "StartSpawn"
	spawn.Anchored = true
	spawn.Neutral = true
	spawn.Duration = 0
	spawn.Transparency = 0.1
	spawn.Material = Enum.Material.SmoothPlastic
	spawn.Color = Color3.fromRGB(82, 226, 255)
	spawn.Size = Vector3.new(8, 1, 8)
	spawn.CFrame = ObbyConfig.StartCFrame
	spawn.Parent = root

	createTextGui(spawn, "START", Color3.fromRGB(210, 248, 255), Vector3.new(0, 4.5, 0))
	return startPad, spawn
end

local function createPlatform(root, data, index)
	local platform = newPart({
		parent = root,
		name = data.name,
		size = data.size,
		position = data.position,
		color = data.color,
		material = Enum.Material.SmoothPlastic,
	})

	createTextGui(platform, tostring(index), Color3.fromRGB(255, 255, 255), Vector3.new(0, 3.4, 0))
	return platform
end

local function createGoal(root)
	local platformData = ObbyConfig.GoalPlatform
	local goal = newPart({
		parent = root,
		name = platformData.name,
		size = platformData.size,
		position = platformData.position,
		color = platformData.color,
		material = Enum.Material.SmoothPlastic,
	})
	goal:SetAttribute("IsGoal", true)

	local trigger = newPart({
		parent = root,
		name = "GoalTrigger",
		size = Vector3.new(platformData.size.X * 0.7, 4, platformData.size.Z * 0.7),
		position = platformData.position + Vector3.new(0, 3, 0),
		color = Color3.fromRGB(255, 255, 255),
		material = Enum.Material.ForceField,
		canCollide = false,
	})
	trigger.Transparency = 1
	trigger:SetAttribute("IsGoalTrigger", true)

	createTextGui(goal, "GOAL", Color3.fromRGB(66, 46, 10), Vector3.new(0, 4.4, 0))
	return goal, trigger
end

local function createStar(root)
	local holder = Instance.new("Model")
	holder.Name = "GoalTrophy"
	holder.Parent = root

	local cup = newPart({
		parent = holder,
		name = "Cup",
		size = Vector3.new(2.8, 2.2, 2.2),
		position = ObbyConfig.Star.position + Vector3.new(0, 1.8, 0),
		color = Color3.fromRGB(235, 194, 72),
		material = Enum.Material.SmoothPlastic,
		canCollide = false,
	})

	local stem = newPart({
		parent = holder,
		name = "Stem",
		size = Vector3.new(0.9, 1.8, 0.9),
		position = ObbyConfig.Star.position + Vector3.new(0, 0.3, 0),
		color = Color3.fromRGB(214, 175, 62),
		material = Enum.Material.SmoothPlastic,
		canCollide = false,
	})

	local base = newPart({
		parent = holder,
		name = "Base",
		size = Vector3.new(2.6, 0.8, 2.6),
		position = ObbyConfig.Star.position + Vector3.new(0, -1.1, 0),
		color = Color3.fromRGB(58, 36, 18),
		material = Enum.Material.SmoothPlastic,
		canCollide = false,
	})

	local leftHandle = newPart({
		parent = holder,
		name = "LeftHandle",
		size = Vector3.new(0.5, 1.2, 0.5),
		position = ObbyConfig.Star.position + Vector3.new(-1.8, 1.9, 0),
		color = Color3.fromRGB(235, 194, 72),
		material = Enum.Material.SmoothPlastic,
		canCollide = false,
	})
	leftHandle.CFrame = CFrame.new(ObbyConfig.Star.position + Vector3.new(-1.8, 1.9, 0)) * CFrame.Angles(0, 0, math.rad(28))

	local rightHandle = newPart({
		parent = holder,
		name = "RightHandle",
		size = Vector3.new(0.5, 1.2, 0.5),
		position = ObbyConfig.Star.position + Vector3.new(1.8, 1.9, 0),
		color = Color3.fromRGB(235, 194, 72),
		material = Enum.Material.SmoothPlastic,
		canCollide = false,
	})
	rightHandle.CFrame = CFrame.new(ObbyConfig.Star.position + Vector3.new(1.8, 1.9, 0)) * CFrame.Angles(0, 0, math.rad(-28))

	holder.PrimaryPart = cup
	createTextGui(cup, "TROPHY", Color3.fromRGB(255, 250, 200), Vector3.new(0, 4.8, 0))
	return holder
end

local function teleportCharacterToStart(character)
	local rootPart = character and character:FindFirstChild("HumanoidRootPart")
	if not rootPart then
		return
	end
	rootPart.CFrame = ObbyConfig.StartCFrame
	rootPart.AssemblyLinearVelocity = Vector3.zero
	rootPart.AssemblyAngularVelocity = Vector3.zero
end

local function resetPlayer(player)
	local character = player.Character
	if character then
		character:SetAttribute(COMPLETION_ATTR, false)
		teleportCharacterToStart(character)
	end
end

local function wireCharacterReset(player, character)
	character:SetAttribute(COMPLETION_ATTR, false)
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local rootPart = character:WaitForChild("HumanoidRootPart", 5)
	if humanoid then
		humanoid.WalkSpeed = 16
	end
	if rootPart then
		task.defer(function()
			teleportCharacterToStart(character)
		end)
	end
end

local root = ensureRoot()
createStartArea(root)
for index, platformData in ipairs(ObbyConfig.Platforms) do
	createPlatform(root, platformData, index)
end
local goal, goalTrigger = createGoal(root)
local star = createStar(root)

goalTrigger.Touched:Connect(function(hit)
	local character = hit and hit.Parent
	if not character then
		return
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoid then
		return
	end
	if character:GetAttribute(COMPLETION_ATTR) then
		return
	end
	character:SetAttribute(COMPLETION_ATTR, true)
	createTextGui(goal, "CLEARED!", Color3.fromRGB(255, 255, 255), Vector3.new(0, 7.2, 0))
end)

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		wireCharacterReset(player, character)
	end)

	if player.Character then
		wireCharacterReset(player, player.Character)
	end
end)

for _, player in ipairs(Players:GetPlayers()) do
	if player.Character then
		wireCharacterReset(player, player.Character)
	end
	player.CharacterAdded:Connect(function(character)
		wireCharacterReset(player, character)
	end)
end

RunService.Heartbeat:Connect(function()
	local now = os.clock()
	local bob = math.sin(now * ObbyConfig.Star.bobSpeed) * ObbyConfig.Star.bobAmplitude
	local baseCf = CFrame.new(ObbyConfig.Star.position + Vector3.new(0, bob, 0))
	local spinCf = CFrame.Angles(0, now * ObbyConfig.Star.rotationSpeed, 0)
	if star.PrimaryPart then
		star:PivotTo(baseCf * spinCf)
	end

	for _, player in ipairs(Players:GetPlayers()) do
		local character = player.Character
		local rootPart = character and character:FindFirstChild("HumanoidRootPart")
		if rootPart and rootPart.Position.Y < ObbyConfig.FALL_RESET_Y then
			resetPlayer(player)
		end
	end
end)
