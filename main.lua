local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

local GUI_NAME = "SN_HUB_GUI"
local LOGO_ID = "rbxassetid://86267345790025"

local old = PlayerGui:FindFirstChild(GUI_NAME)
if old then
	old:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = GUI_NAME
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

--// MAIN

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 430, 0, 280)
Main.Position = UDim2.new(0.5, -215, 0.5, -140)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 15)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(65, 65, 70)
MainStroke.Thickness = 1
MainStroke.Parent = Main

--// TOP BAR

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 55)
TopBar.BackgroundColor3 = Color3.fromRGB(24, 24, 27)
TopBar.BorderSizePixel = 0
TopBar.Parent = Main

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 15)
TopCorner.Parent = TopBar

local Title = Instance.new("TextLabel")
Title.Position = UDim2.new(0, 18, 0, 8)
Title.Size = UDim2.new(1, -80, 0, 23)
Title.BackgroundTransparency = 1
Title.Text = "SN HUB"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local Subtitle = Instance.new("TextLabel")
Subtitle.Position = UDim2.new(0, 18, 0, 31)
Subtitle.Size = UDim2.new(1, -80, 0, 16)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "Muscle Legends 2"
Subtitle.TextColor3 = Color3.fromRGB(130, 130, 135)
Subtitle.TextSize = 11
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = TopBar

local Minimize = Instance.new("ImageButton")
Minimize.Size = UDim2.new(0, 38, 0, 38)
Minimize.Position = UDim2.new(1, -50, 0, 8)
Minimize.BackgroundColor3 = Color3.fromRGB(32, 32, 36)
Minimize.Image = LOGO_ID
Minimize.ScaleType = Enum.ScaleType.Fit
Minimize.AutoButtonColor = false
Minimize.Parent = TopBar

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 10)
MinCorner.Parent = Minimize

--// CONTENT

local Content = Instance.new("Frame")
Content.Position = UDim2.new(0, 15, 0, 65)
Content.Size = UDim2.new(1, -30, 1, -75)
Content.BackgroundTransparency = 1
Content.Parent = Main

--// TABS

local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(0, 85, 1, 0)
TabBar.BackgroundColor3 = Color3.fromRGB(22, 22, 25)
TabBar.BorderSizePixel = 0
TabBar.Parent = Content

local TabCorner = Instance.new("UICorner")
TabCorner.CornerRadius = UDim.new(0, 10)
TabCorner.Parent = TabBar

local TabLayout = Instance.new("UIListLayout")
TabLayout.Padding = UDim.new(0, 6)
TabLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabLayout.Parent = TabBar

local TabPadding = Instance.new("UIPadding")
TabPadding.PaddingTop = UDim.new(0, 5)
TabPadding.PaddingLeft = UDim.new(0, 5)
TabPadding.PaddingRight = UDim.new(0, 5)
TabPadding.Parent = TabBar

local Pages = Instance.new("Frame")
Pages.Position = UDim2.new(0, 95, 0, 0)
Pages.Size = UDim2.new(1, -95, 1, 0)
Pages.BackgroundTransparency = 1
Pages.Parent = Content

--// WINDOW LIBRARY

local window = {}

function window:AddTab(tabName)

	local TabButton = Instance.new("TextButton")
	TabButton.Size = UDim2.new(1, -10, 0, 38)
	TabButton.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
	TabButton.BorderSizePixel = 0
	TabButton.Text = tabName
	TabButton.TextColor3 = Color3.fromRGB(220, 220, 225)
	TabButton.TextSize = 12
	TabButton.Font = Enum.Font.GothamMedium
	TabButton.AutoButtonColor = false
	TabButton.Parent = TabBar

	local ButtonCorner = Instance.new("UICorner")
	ButtonCorner.CornerRadius = UDim.new(0, 8)
	ButtonCorner.Parent = TabButton

	local Page = Instance.new("ScrollingFrame")
	Page.Name = tabName
	Page.Size = UDim2.new(1, 0, 1, 0)
	Page.BackgroundTransparency = 1
	Page.BorderSizePixel = 0
	Page.ScrollBarThickness = 3
	Page.CanvasSize = UDim2.new(0, 0, 0, 0)
	Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Page.Visible = false
	Page.Parent = Pages

	local PageLayout = Instance.new("UIListLayout")
	PageLayout.Padding = UDim.new(0, 7)
	PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
	PageLayout.Parent = Page

	local PagePadding = Instance.new("UIPadding")
	PagePadding.PaddingTop = UDim.new(0, 5)
	PagePadding.PaddingRight = UDim.new(0, 5)
	PagePadding.PaddingLeft = UDim.new(0, 5)
	PagePadding.Parent = Page

	TabButton.Activated:Connect(function()

		for _, child in ipairs(Pages:GetChildren()) do
			if child:IsA("ScrollingFrame") then
				child.Visible = false
			end
		end

		Page.Visible = true
	end)

	local Tab = {}

	--// LABEL

	function Tab:AddLabel(text)

		local Label = Instance.new("TextLabel")
		Label.Size = UDim2.new(1, -10, 0, 30)
		Label.BackgroundTransparency = 1
		Label.Text = text
		Label.TextColor3 = Color3.fromRGB(255, 255, 255)
		Label.TextSize = 16
		Label.Font = Enum.Font.GothamBold
		Label.TextXAlignment = Enum.TextXAlignment.Left
		Label.Parent = Page

		return Label
	end

	--// SWITCH

	function Tab:AddSwitch(name, callback)

		local Button = Instance.new("TextButton")
		Button.Size = UDim2.new(1, -10, 0, 40)
		Button.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
		Button.BorderSizePixel = 0
		Button.Text = name
		Button.TextColor3 = Color3.fromRGB(235, 235, 240)
		Button.TextSize = 13
		Button.Font = Enum.Font.GothamMedium
		Button.TextXAlignment = Enum.TextXAlignment.Left
		Button.AutoButtonColor = false
		Button.Parent = Page

		local Padding = Instance.new("UIPadding")
		Padding.PaddingLeft = UDim.new(0, 12)
		Padding.Parent = Button

		local Corner = Instance.new("UICorner")
		Corner.CornerRadius = UDim.new(0, 9)
		Corner.Parent = Button

		local Indicator = Instance.new("Frame")
		Indicator.Size = UDim2.new(0, 9, 0, 9)
		Indicator.Position = UDim2.new(1, -22, 0.5, -4)
		Indicator.BackgroundColor3 = Color3.fromRGB(80, 80, 85)
		Indicator.BorderSizePixel = 0
		Indicator.Parent = Button

		local IndicatorCorner = Instance.new("UICorner")
		IndicatorCorner.CornerRadius = UDim.new(1, 0)
		IndicatorCorner.Parent = Indicator

		local enabled = false

		local Switch = {}

		function Switch:Set(value)

			enabled = value

			if enabled then

				Indicator.BackgroundColor3 =
					Color3.fromRGB(0, 220, 100)

				Button.BackgroundColor3 =
					Color3.fromRGB(25, 55, 40)

			else

				Indicator.BackgroundColor3 =
					Color3.fromRGB(80, 80, 85)

				Button.BackgroundColor3 =
					Color3.fromRGB(30, 30, 34)
			end

			callback(enabled)
		end

		Button.Activated:Connect(function()
			Switch:Set(not enabled)
		end)

		return Switch
	end

	--// DROPDOWN

	function Tab:AddDropdown(name, callback)

		local Button = Instance.new("TextButton")
		Button.Size = UDim2.new(1, -10, 0, 40)
		Button.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
		Button.BorderSizePixel = 0
		Button.Text = name
		Button.TextColor3 = Color3.fromRGB(235, 235, 240)
		Button.TextSize = 13
		Button.Font = Enum.Font.GothamMedium
		Button.AutoButtonColor = false
		Button.Parent = Page

		local Corner = Instance.new("UICorner")
		Corner.CornerRadius = UDim.new(0, 9)
		Corner.Parent = Button

		local Dropdown = {
			Items = {}
		}

		function Dropdown:Add(item)
			table.insert(Dropdown.Items, item)
		end

		Button.Activated:Connect(function()

			if #Dropdown.Items == 0 then
				return
			end

			local current =
				Button:GetAttribute("SelectedIndex") or 0

			local index = current + 1

			if index > #Dropdown.Items then
				index = 1
			end

			Button:SetAttribute("SelectedIndex", index)

			local selection =
				Dropdown.Items[index]

			Button.Text =
				name .. ": " .. selection

			callback(selection)
		end)

		return Dropdown
	end

	return Tab
end

-- HOME TAB

local MainTab = window:AddTab("Home")

MainTab:AddLabel("Important:").TextSize = 22

--// ANTI FLING

local antiKnockbackSwitch =
	MainTab:AddSwitch("Anti Fling", function(bool)

		local character =
			Players.LocalPlayer.Character

		if not character then
			return
		end

		local rootPart =
			character:FindFirstChild("HumanoidRootPart")

		if not rootPart then
			return
		end

		if bool then

			if not rootPart:FindFirstChild("SN_AntiFling") then

				local bodyVelocity =
					Instance.new("BodyVelocity")

				bodyVelocity.Name = "SN_AntiFling"
				bodyVelocity.MaxForce =
					Vector3.new(100000, 0, 100000)

				bodyVelocity.Velocity =
					Vector3.zero

				bodyVelocity.P = 1250
				bodyVelocity.Parent = rootPart
			end

		else

			local existing =
				rootPart:FindFirstChild("SN_AntiFling")

			if existing then
				existing:Destroy()
			end
		end
	end)

antiKnockbackSwitch:Set(true)

--// LOCK POSITION

local lockConnection

local lockSwitch =
	MainTab:AddSwitch("Lock Position", function(Value)

		local currentPlayer =
			Players.LocalPlayer

		if Value then

			if lockConnection then
				lockConnection:Disconnect()
			end

			lockConnection =
				RunService.Heartbeat:Connect(function()

					local char =
						currentPlayer.Character

					if not char then
						return
					end

					local hrp =
						char:FindFirstChild("HumanoidRootPart")

					local humanoid =
						char:FindFirstChildOfClass("Humanoid")

					if not hrp or not humanoid then
						return
					end

					if not humanoid:FindFirstChild("LockState") then

						humanoid.WalkSpeed = 0
						humanoid.JumpPower = 0
						humanoid.AutoRotate = false

						humanoid:ChangeState(
							Enum.HumanoidStateType.Physics
						)

						local marker =
							Instance.new("BoolValue")

						marker.Name = "LockState"
						marker.Value = true
						marker.Parent = humanoid

						humanoid:SetAttribute(
							"LockCFrame",
							hrp.CFrame
						)
					end

					local savedCFrame =
						humanoid:GetAttribute("LockCFrame")

					if savedCFrame then

						hrp.Velocity =
							Vector3.zero

						hrp.RotVelocity =
							Vector3.zero

						hrp.CFrame =
							savedCFrame
					end
				end)

		else

			if lockConnection then
				lockConnection:Disconnect()
				lockConnection = nil
			end

			local char =
				currentPlayer.Character

			if char then

				local humanoid =
					char:FindFirstChildOfClass("Humanoid")

				if humanoid then

					humanoid.WalkSpeed = 250
					humanoid.JumpPower = 50
					humanoid.AutoRotate = true

					humanoid:ChangeState(
						Enum.HumanoidStateType.GettingUp
					)

					local marker =
						humanoid:FindFirstChild("LockState")

					if marker then
						marker:Destroy()
					end

					humanoid:SetAttribute(
						"LockCFrame",
						nil
					)
				end
			end
		end
	end)

lockSwitch:Set(false)

--// SHOW PETS

local showPetsSwitch =
	MainTab:AddSwitch("Show Pets", function(bool)

		local hidePets =
			Players.LocalPlayer:FindFirstChild("hidePets")

		if hidePets then
			hidePets.Value = bool
		end
	end)

showPetsSwitch:Set(false)

MainTab:AddLabel("Misc:").TextSize = 22

--// INFINITE JUMP

local infiniteJumpConnection

MainTab:AddSwitch("Infinite Jump", function(bool)

	_G.InfiniteJump = bool

	if bool then

		if infiniteJumpConnection then
			infiniteJumpConnection:Disconnect()
		end

		infiniteJumpConnection =
			UserInputService.JumpRequest:Connect(function()

				if not _G.InfiniteJump then
					return
				end

				local character =
					Players.LocalPlayer.Character

				if not character then
					return
				end

				local humanoid =
					character:FindFirstChildOfClass("Humanoid")

				if humanoid then
					humanoid:ChangeState(
						Enum.HumanoidStateType.Jumping
					)
				end
			end)

	else

		if infiniteJumpConnection then
			infiniteJumpConnection:Disconnect()
			infiniteJumpConnection = nil
		end
	end
end)

--// WALK ON WATER

local parts = {}

local partSize = 2048
local totalDistance = 50000
local startPosition =
	Vector3.new(-2, -9.5, -2)

local function createAllParts()

	local numberOfParts =
		math.ceil(totalDistance / partSize)

	for x = 0, numberOfParts - 1 do

		for z = 0, numberOfParts - 1 do

			local function createPart(pos, name)

				local part =
					Instance.new("Part")

				part.Size =
					Vector3.new(
						partSize,
						1,
						partSize
					)

				part.Position = pos
				part.Anchored = true
				part.Transparency = 1
				part.CanCollide = true
				part.Name = name
				part.Parent = workspace

				return part
			end

			table.insert(
				parts,
				createPart(
					startPosition +
						Vector3.new(
							x * partSize,
							0,
							z * partSize
						),
					"Part_Side_" .. x .. "_" .. z
				)
			)

			table.insert(
				parts,
				createPart(
					startPosition +
						Vector3.new(
							-x * partSize,
							0,
							z * partSize
						),
					"Part_LeftRight_" .. x .. "_" .. z
				)
			)

			table.insert(
				parts,
				createPart(
					startPosition +
						Vector3.new(
							-x * partSize,
							0,
							-z * partSize
						),
					"Part_UpLeft_" .. x .. "_" .. z
				)
			)

			table.insert(
				parts,
				createPart(
					startPosition +
						Vector3.new(
							x * partSize,
							0,
							-z * partSize
						),
					"Part_UpRight_" .. x .. "_" .. z
				)
			)
		end
	end
end

task.spawn(createAllParts)

local walkOnWaterSwitch =
	MainTab:AddSwitch("Walk on Water", function(bool)

		for _, part in ipairs(parts) do

			if part and part.Parent then
				part.CanCollide = bool
			end
		end
	end)

walkOnWaterSwitch:Set(true)

--// CHANGE TIME

local timeDropdown =
	MainTab:AddDropdown(
		"Change Time",
		function(selection)

			local lighting =
				game:GetService("Lighting")

			if selection == "Night" then

				lighting.ClockTime = 0

			elseif selection == "Day" then

				lighting.ClockTime = 12

			elseif selection == "Midnight" then

				lighting.ClockTime = 6
			end
		end
	)

timeDropdown:Add("Night")
timeDropdown:Add("Day")
timeDropdown:Add("Midnight")

-- FARM TAB

local FarmTab = window:AddTab("Farm")

FarmTab:AddLabel("Farming:").TextSize = 22

--// AUTO WEIGHT

local autoWeightSwitch =
	FarmTab:AddSwitch("Auto Weight", function(Value)

		_G.AutoWeight = Value

		local localPlayer =
			Players.LocalPlayer

		if Value then

			local character =
				localPlayer.Character

			if character then

				local humanoid =
					character:FindFirstChildOfClass("Humanoid")

				local weightTool =
					localPlayer.Backpack:FindFirstChild("Weight")

				if humanoid and weightTool then
					humanoid:EquipTool(weightTool)
				end
			end

			task.spawn(function()

				while _G.AutoWeight do

					local character =
						localPlayer.Character

					if character then

						local humanoid =
							character:FindFirstChildOfClass("Humanoid")

						local equipped =
							character:FindFirstChild("Weight")

						if not equipped then

							local backpackWeight =
								localPlayer.Backpack:FindFirstChild("Weight")

							if humanoid and backpackWeight then
								humanoid:EquipTool(
									backpackWeight
								)
							end
						end
					end

					if not _G.AutoWeight then
						break
					end

					local muscleEvent =
						localPlayer:FindFirstChild("muscleEvent")

					if muscleEvent then
						muscleEvent:FireServer("rep")
					end

					task.wait(0.1)
				end
			end)

		else

			local character =
				localPlayer.Character

			if character then

				local equipped =
					character:FindFirstChild("Weight")

				if equipped then
					equipped.Parent =
						localPlayer.Backpack
				end
			end
		end
	end)

autoWeightSwitch:Set(false)

--// AUTO PUSHUPS

local autoPushupsSwitch =
	FarmTab:AddSwitch("Auto Pushups", function(Value)

		_G.AutoPushups = Value

		local localPlayer =
			Players.LocalPlayer

		if Value then

			local character =
				localPlayer.Character

			if character then

				local humanoid =
					character:FindFirstChildOfClass("Humanoid")

				local pushupsTool =
					localPlayer.Backpack:FindFirstChild("Pushups")

				if humanoid and pushupsTool then
					humanoid:EquipTool(pushupsTool)
				end
			end

			task.spawn(function()

				while _G.AutoPushups do

					local character =
						localPlayer.Character

					if character then

						local humanoid =
							character:FindFirstChildOfClass("Humanoid")

						local equipped =
							character:FindFirstChild("Pushups")

						if not equipped then

							local backpackPushups =
								localPlayer.Backpack:FindFirstChild("Pushups")

							if humanoid and backpackPushups then
								humanoid:EquipTool(
									backpackPushups
								)
							end
						end
					end

					if not _G.AutoPushups then
						break
					end

					local muscleEvent =
						localPlayer:FindFirstChild("muscleEvent")

					if muscleEvent then
						muscleEvent:FireServer("rep")
					end

					task.wait(0.1)
				end
			end)

		else

			local character =
				localPlayer.Character

			if character then

				local equipped =
					character:FindFirstChild("Pushups")

				if equipped then
					equipped.Parent =
						localPlayer.Backpack
				end
			end
		end
	end)

autoPushupsSwitch:Set(false)

--// AUTO SPIN WHEEL

FarmTab:AddSwitch("Auto Spin Wheel", function(bool)
    _G.AutoSpinWheel = bool

    if bool then
        task.spawn(function()
            while _G.AutoSpinWheel and task.wait(1) do
                game:GetService("ReplicatedStorage").rEvents.openFortuneWheelRemote:InvokeServer(
                    "openFortuneWheel",
                    game:GetService("ReplicatedStorage").fortuneWheelChances["Fortune Wheel"]
                )
            end
        end)
    end
end)


--// ANTI LAG

FarmTab:AddButton = FarmTab.AddButton or function(self, name, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -10, 0, 40)
    Button.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
    Button.BorderSizePixel = 0
    Button.Text = name
    Button.TextColor3 = Color3.fromRGB(235, 235, 240)
    Button.TextSize = 13
    Button.Font = Enum.Font.GothamMedium
    Button.AutoButtonColor = false
    Button.Parent = self

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 9)
    Corner.Parent = Button

    Button.Activated:Connect(callback)
    return Button
end

FarmTab:AddButton("Anti Lag", function()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("ParticleEmitter") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
            v.Enabled = false
        end
    end

    local lighting = game:GetService("Lighting")
    lighting.GlobalShadows = false
    lighting.FogEnd = 9e9
    lighting.Brightness = 0

    settings().Rendering.QualityLevel = 1

    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("Decal") or v:IsA("Texture") then
            v.Transparency = 1
        elseif v:IsA("BasePart") and not v:IsA("MeshPart") then
            v.Material = Enum.Material.SmoothPlastic
            if not (v.Parent and (v.Parent:FindFirstChild("Humanoid") or (v.Parent.Parent and v.Parent.Parent:FindFirstChild("Humanoid")))) then
                v.Reflectance = 0
            end
        end
    end

    for _, v in pairs(lighting:GetChildren()) do
        if v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("BloomEffect") or v:IsA("DepthOfFieldEffect") then
            v.Enabled = false
        end
    end

    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "anti lag activado",
        Text = "Full optimization applied!",
        Duration = 5
    })
end)

-- CREDITS TAB

local CreditsTab = window:AddTab("Credits")

CreditsTab:AddLabel("Credits").TextSize = 22
CreditsTab:AddLabel("SN hub version 1.0")
CreditsTab:AddLabel("Created by Emiliano(SN)")
CreditsTab:AddLabel("Final version coming soon")

-- MINIMIZE

local Minimized = false
local Animating = false

local FloatingLogo =
	Instance.new("ImageButton")

FloatingLogo.Name = "FloatingLogo"
FloatingLogo.Size =
	UDim2.new(0, 65, 0, 65)

FloatingLogo.Position =
	UDim2.new(0, 25, 0.5, -32)

FloatingLogo.BackgroundColor3 =
	Color3.fromRGB(12, 12, 14)

FloatingLogo.Image = LOGO_ID
FloatingLogo.ScaleType =
	Enum.ScaleType.Fit

FloatingLogo.AutoButtonColor = false
FloatingLogo.Visible = false
FloatingLogo.Parent = ScreenGui

local FloatingCorner =
	Instance.new("UICorner")

FloatingCorner.CornerRadius =
	UDim.new(0, 16)

FloatingCorner.Parent =
	FloatingLogo

Minimize.Activated:Connect(function()

	if Minimized or Animating then
		return
	end

	Animating = true
	Minimized = true

	local close =
		TweenService:Create(
			Main,
			TweenInfo.new(
				0.28,
				Enum.EasingStyle.Back,
				Enum.EasingDirection.In
			),
			{
				Size = UDim2.new(0, 5, 0, 5),
				Position = UDim2.new(0, 55, 0.5, -2)
			}
		)

	close:Play()

	close.Completed:Once(function()

		Main.Visible = false

		FloatingLogo.Visible = true
		FloatingLogo.Size =
			UDim2.new(0, 5, 0, 5)

		TweenService:Create(
			FloatingLogo,
			TweenInfo.new(
				0.4,
				Enum.EasingStyle.Back,
				Enum.EasingDirection.Out
			),
			{
				Size =
					UDim2.new(0, 65, 0, 65)
			}
		):Play()

		Animating = false
	end)
end)

FloatingLogo.Activated:Connect(function()

	if not Minimized or Animating then
		return
	end

	Animating = true
	Minimized = false

	local hide =
		TweenService:Create(
			FloatingLogo,
			TweenInfo.new(
				0.2,
				Enum.EasingStyle.Back,
				Enum.EasingDirection.In
			),
			{
				Size =
					UDim2.new(0, 5, 0, 5)
			}
		)

	hide:Play()

	hide.Completed:Once(function()

		FloatingLogo.Visible = false

		Main.Visible = true

		Main.Size =
			UDim2.new(0, 5, 0, 5)

		Main.Position =
			UDim2.new(0, 55, 0.5, -2)

		TweenService:Create(
			Main,
			TweenInfo.new(
				0.4,
				Enum.EasingStyle.Back,
				Enum.EasingDirection.Out
			),
			{
				Size =
					UDim2.new(0, 430, 0, 280),

				Position =
					UDim2.new(
						0.5,
						-215,
						0.5,
						-140
					)
			}
		):Play()

		Animating = false
	end)
end)

-- DRAG

local dragging = false
local dragStart
local startPosition

TopBar.InputBegan:Connect(function(input)

	if input.UserInputType ==
		Enum.UserInputType.MouseButton1
		or input.UserInputType ==
		Enum.UserInputType.Touch then

		dragging = true
		dragStart = input.Position
		startPosition = Main.Position

		input.Changed:Connect(function()

			if input.UserInputState ==
				Enum.UserInputState.End then

				dragging = false
			end
		end)
	end
end)

UserInputService.InputChanged:Connect(function(input)

	if not dragging then
		return
	end

	if input.UserInputType ==
		Enum.UserInputType.MouseMovement
		or input.UserInputType ==
		Enum.UserInputType.Touch then

		local delta =
			input.Position - dragStart

		Main.Position =
			UDim2.new(
				startPosition.X.Scale,
				startPosition.X.Offset + delta.X,
				startPosition.Y.Scale,
				startPosition.Y.Offset + delta.Y
			)
	end
end)

-- OPEN ANIMATION

Main.Size =
	UDim2.new(0, 20, 0, 20)

Main.Position =
	UDim2.new(
		0.5,
		-10,
		0.5,
		-10
	)

task.defer(function()

	TweenService:Create(
		Main,
		TweenInfo.new(
			0.4,
			Enum.EasingStyle.Back,
			Enum.EasingDirection.Out
		),
		{
			Size =
				UDim2.new(
					0,
					430,
					0,
					280
				),

			Position =
				UDim2.new(
					0.5,
					-215,
					0.5,
					-140
				)
		}
	):Play()
end)

--// HOME DEFAULT

for _, page in ipairs(Pages:GetChildren()) do

	if page:IsA("ScrollingFrame") then
		page.Visible = false
	end
end

local homePage =
	Pages:FindFirstChild("Home")

if homePage then
	homePage.Visible = true
end
