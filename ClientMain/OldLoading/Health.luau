local Players = game.Players

local player = Players.LocalPlayer

local allGui = player.PlayerGui.OldLookGui






-- Username display
allGui.TopBarFrame.Username.Text = player.Name



-- Health
game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Health,false)

local frame = allGui.TopBarFrame.HealthContainer
local bar = frame.HealthFill
local redVignette = allGui.HurtVignette

local lastHPVal = 0
local vignetteTween = game.TweenService:Create(redVignette,
	TweenInfo.new(0.3, Enum.EasingStyle.Linear), {ImageTransparency = 1})

--local greenColor = Color3.new(0.1, 1, 0.42)
--local yellowColor = Color3.new(1, 1, 0)
--local redColor = Color3.new(1, 0, 0)


game.RunService.RenderStepped:Connect(function()

	local char = player.Character
	if not char then return end
	local hum:Humanoid = game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
	if not hum then return end

	-- health update
	local hpFrac = hum.Health/hum.MaxHealth

	bar.Size = UDim2.new(hpFrac, 0, 1, 0)
	frame.Visible = not (hpFrac==1)
	if hpFrac>0.5 then
		bar.BackgroundColor3 = Color3.new(
			0.1 + (1-hpFrac)*2*0.9,
			1,
			0.42 - (1-hpFrac)*2*0.42)
	else
		bar.BackgroundColor3 = Color3.new(
			1,
			1 - (0.5-hpFrac)*2*1,
			0)
	end

	-- vignette
	if lastHPVal-hum.Health>5 then
		vignetteTween:Cancel()
		redVignette.ImageTransparency = 0.4
		vignetteTween:Play()
	end
	lastHPVal = hum.Health
end)






return nil