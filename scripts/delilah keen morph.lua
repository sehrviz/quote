-------------------------------------------------------------------------------------------------------------------------------

-- original source from unable (http://boxten.xyz/dandys-world-morpher.lua)
local args = ... or {}
local cloneref = cloneref or function(...) return ... end

local rs = cloneref(game:GetService("RunService"))
local ws = cloneref(game:GetService("Workspace"))
local plrs = cloneref(game:GetService("Players"))
local uis = cloneref(game:GetService("UserInputService"))

local plr = plrs.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")

local hiddenui = (gethui and gethui()) or cloneref(game:GetService("CoreGui"))
local getgenv = (getgenv and getgenv()) or _G

local charyoff = args.characterYOffset or 1
local nametagyoff = args.nameTagYOffset or 3

-------------------------------------------------------------------------------------------------------------------------------

if getgenv.csmorphed then return end
getgenv.csmorphed = true

local csmorph = loadstring(game:HttpGet("https://raw.githubusercontent.com/did-i-leave-the-oven-on/Dandys-World-serialized/refs/heads/main/humans/delilah%20keen.lua"))()
if not csmorph then
	getgenv.csmorphed = false
	warn("failed to load the morph model")
	return
end
csmorph.Parent = ws

-------------------------------------------------------------------------------------------------------------------------------

local animfolder = csmorph:FindFirstChild("Animations")
if not animfolder then
	warn("no Animations folder found on the morph model. animations will not play")
end

local function idof(name)
	local anim = animfolder and animfolder:FindFirstChild(name)
	return anim and anim:IsA("Animation") and anim.AnimationId or nil
end

local idling = idof("Idle")
local walking = idof("Walk")
local running = idof("Run")
local quirking = idof("Quirk")

for name, id in pairs({ Idle = idling, Walk = walking, Run = running, Quirk = quirking }) do
	if not id then
		warn("morph animation missing: " .. name .. " (check the names in the Animations folder)")
	end
end

-------------------------------------------------------------------------------------------------------------------------------

local sgui = Instance.new("ScreenGui")
sgui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sgui.Parent = hiddenui

local container = Instance.new("Frame")
container.BackgroundTransparency = 1
container.BorderSizePixel = 0
container.AnchorPoint = Vector2.new(0.5, 1)
container.Size = UDim2.fromOffset(300, 60)
container.Position = UDim2.new(0.5, 0, 1, -100)
container.Parent = sgui

local frame = Instance.new("Frame")
frame.BorderSizePixel = 0
frame.BackgroundTransparency = 1
frame.AnchorPoint = Vector2.new(0.5, 0)
frame.Size = UDim2.new(1, 0, 0, 30)
frame.Position = UDim2.fromScale(0.5, 0)
frame.Parent = container

local textLabel = Instance.new("TextLabel")
textLabel.Text = "character y offset"
textLabel.BackgroundTransparency = 1
textLabel.BorderSizePixel = 0
textLabel.TextSize = 14
textLabel.Size = UDim2.new(0, 100, 1, 0)
textLabel.FontFace = Font.fromName("Arial", Enum.FontWeight.Bold)
textLabel.TextXAlignment = Enum.TextXAlignment.Right
textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
textLabel.Parent = frame

local bar = Instance.new("Frame")
bar.BorderSizePixel = 0
bar.AnchorPoint = Vector2.new(1, 0.5)
bar.Size = UDim2.new(1, -110, 0, 2)
bar.Position = UDim2.fromScale(1, 0.5)
bar.BorderColor3 = Color3.fromRGB(0, 0, 0)
bar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
bar.Parent = frame

local dragger = Instance.new("Frame")
dragger.BorderSizePixel = 0
dragger.AnchorPoint = Vector2.new(0, 0.5)
dragger.Size = UDim2.fromOffset(2, 20)
dragger.Position = UDim2.new(0, 110, 0.5, 0)
dragger.BorderColor3 = Color3.fromRGB(0, 0, 0)
dragger.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
dragger.Parent = frame

local hitbox = Instance.new("ImageButton")
hitbox.BackgroundTransparency = 1
hitbox.BorderSizePixel = 0
hitbox.AnchorPoint = Vector2.new(0.5, 0)
hitbox.Size = UDim2.fromOffset(20, 20)
hitbox.Position = UDim2.fromScale(0.5, 0)
hitbox.Parent = dragger

local frame_2 = Instance.new("Frame")
frame_2.BorderSizePixel = 0
frame_2.BackgroundTransparency = 1
frame_2.AnchorPoint = Vector2.new(0.5, 0)
frame_2.Size = UDim2.new(1, 0, 0, 30)
frame_2.Position = UDim2.new(0.5, 0, 0, 30)
frame_2.Parent = container

local textLabel_2 = Instance.new("TextLabel")
textLabel_2.Text = "name tag y offset"
textLabel_2.BackgroundTransparency = 1
textLabel_2.BorderSizePixel = 0
textLabel_2.TextSize = 14
textLabel_2.Size = UDim2.new(0, 100, 1, 0)
textLabel_2.FontFace = Font.fromName("Arial", Enum.FontWeight.Bold)
textLabel_2.TextXAlignment = Enum.TextXAlignment.Right
textLabel_2.TextColor3 = Color3.fromRGB(255, 255, 255)
textLabel_2.Parent = frame_2

local bar_2 = Instance.new("Frame")
bar_2.BorderSizePixel = 0
bar_2.AnchorPoint = Vector2.new(1, 0.5)
bar_2.Size = UDim2.new(1, -110, 0, 2)
bar_2.Position = UDim2.fromScale(1, 0.5)
bar_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
bar_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
bar_2.Parent = frame_2

local dragger_2 = Instance.new("Frame")
dragger_2.BorderSizePixel = 0
dragger_2.AnchorPoint = Vector2.new(0, 0.5)
dragger_2.Size = UDim2.fromOffset(2, 20)
dragger_2.Position = UDim2.new(0, 110, 0.5, 0)
dragger_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
dragger_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
dragger_2.Parent = frame_2

local hitbox_2 = Instance.new("ImageButton")
hitbox_2.BackgroundTransparency = 1
hitbox_2.BorderSizePixel = 0
hitbox_2.AnchorPoint = Vector2.new(0.5, 0)
hitbox_2.Size = UDim2.fromOffset(20, 20)
hitbox_2.Position = UDim2.fromScale(0.5, 0)
hitbox_2.Parent = dragger_2

local textButton = Instance.new("TextButton")
textButton.Text = "[ finish ]"
textButton.TextSize = 14
textButton.BorderSizePixel = 0
textButton.BackgroundTransparency = 1
textButton.AnchorPoint = Vector2.new(0.5, 0)
textButton.Position = UDim2.fromScale(0.5, 1)
textButton.Size = UDim2.fromOffset(60, 30)
textButton.FontFace = Font.fromName("Arial", Enum.FontWeight.Bold)
textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
textButton.Parent = container

local minimum, maximum = -10, 10
local step = 0.2

local function slider(bar, dragger, hitbox, row, initial, func)
	local dragging = false

	local function set(alpha)
		alpha = math.clamp(alpha, 0, 1)

		local start = bar.AbsolutePosition.X - row.AbsolutePosition.X
		local width = bar.AbsoluteSize.X
		dragger.Position = UDim2.new(0, start + alpha * width - dragger.AbsoluteSize.X / 2, 0.5, 0)

		local value = minimum + alpha * (maximum - minimum)
		if step > 0 then
			value = math.round(value / step) * step
		end
		func(value)
	end

	local function update(x)
		set((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X)
	end

	local function begin(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			update(input.Position.X)
		end
	end

	hitbox.InputBegan:Connect(begin)
	bar.InputBegan:Connect(begin)

	uis.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch) then
			update(input.Position.X)
		end
	end)

	uis.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)

	task.defer(function()
		set((initial - minimum) / (maximum - minimum))
	end)
end

slider(bar, dragger, hitbox, frame, charyoff, function(v)
	charyoff = v
end)

slider(bar_2, dragger_2, hitbox_2, frame_2, nametagyoff, function(v)
	nametagyoff = v
end)

local finished = false

textButton.Activated:Connect(function()
	finished = true
	sgui:Destroy()
end)

-------------------------------------------------------------------------------------------------------------------------------

task.spawn(function()
	local function cleanup()
		rs:UnbindFromRenderStep("csmorph")

		local fakechar = ws:FindFirstChild("csmorphchar")
		if fakechar then fakechar:Destroy() end

		if root:FindFirstChild("NameTag") then
			root.NameTag.Enabled = true
		end

		getgenv.csmorphed = false
	end

	hum.Died:Connect(cleanup)

	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") or part:IsA("Decal") then
			part.Transparency = 1
		end
	end

	local fakechar = csmorph
	local fakeroot = fakechar:FindFirstChild("HumanoidRootPart")
	if not fakeroot then
		warn("morph model has no HumanoidRootPart")
		cleanup()
		return
	end

	fakechar.Name = "csmorphchar"
	if fakechar:FindFirstChild("Animate") then
		fakechar.Animate:Destroy()
	end

	fakechar.Parent = ws

	for _, part in ipairs(fakechar:GetDescendants()) do
		if part:IsA("BasePart") then
			part.Anchored = false
			part.CanCollide = false
			part.Massless = true
		elseif part:IsA("ProximityPrompt") then
			part:Destroy()
		end
	end

	fakeroot.Anchored = true

	local newtag = nil
	local nametag = root:FindFirstChild("NameTag")
	if nametag then
		newtag = nametag:Clone()
		newtag.Adornee = fakeroot
		newtag.Parent = fakeroot
		newtag.ExtentsOffsetWorldSpace = Vector3.new(0, nametagyoff, 0)
		nametag.Enabled = false
	end

	local controller = fakechar:FindFirstChildOfClass("Humanoid")
	local animator = controller:FindFirstChildOfClass("Animator") or Instance.new("Animator", controller)

	local function load(id, looped)
		if not id then return nil end

		local anim = Instance.new("Animation")
		anim.AnimationId = id

		local track = animator:LoadAnimation(anim)
		track.Looped = looped
		track.Priority = Enum.AnimationPriority.Action4

		return track
	end

		local anims = {
		idle = load(idling, true),
		walk = load(walking, true),
		run = load(running, true),
		quirk = load(quirking, false),
	}

	local curtrack = nil
	local laststate = nil

	local function play(state)
		if laststate == state then return end

		local nexttrack = anims[state]

		if curtrack and curtrack ~= nexttrack then
			curtrack:Stop(0.3)
		end

		curtrack = nexttrack
		laststate = state

		if nexttrack and not nexttrack.IsPlaying then
			nexttrack:Play(0.3)
		end
	end

	rs:BindToRenderStep("csmorph", Enum.RenderPriority.Last.Value, function()
		if not fakechar or not fakechar.Parent or not root or hum.Health <= 0 then
			cleanup()
			return
		end

		for _, part in ipairs(fakeroot:GetChildren()) do
			if part:IsA("ProximityPrompt") then
				part:Destroy()
			end
		end

		fakeroot.CFrame = root.CFrame * CFrame.new(0, charyoff, 0)
		if newtag then
			newtag.ExtentsOffsetWorldSpace = Vector3.new(0, nametagyoff, 0)
		end

		local speed = Vector3.new(root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z).Magnitude
		local playerstats = char:FindFirstChild("Stats")
		local sprinting = playerstats and playerstats:FindFirstChild("Sprinting")
			and playerstats.Sprinting.Value == true

		if speed > 0.5 then
			play(sprinting and "run" or "walk")
		else
			play("idle")
		end
	end)
end)

-------------------------------------------------------------------------------------------------------------------------------
