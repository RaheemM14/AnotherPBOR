
local m = require(script.Parent)

-- MOVE STYLE: Buff


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local healPerTick = 50
	local ticks = 6
	local timeBetween = 0.2
	local speedLoss = 30

	-- For visuals
	local intensity = 20
	
	local data1 = {
		Color = Color3.new(0.317647, 1, 0),
		Transparency = 0.8,
		Size = Vector3.new(7,7,7),
		Material = "Neon"
	}
	local finalSize = Vector3.new(14, 14, 14)





	-- ATTACK ITSELF
	
	m.ChangeSpeed(character.Humanoid, -speedLoss)
	
	local part = m.MakePart("Ball", data1, 10)
	part.CFrame = character:GetPivot()
	local weld = m.WeldParts(character.HumanoidRootPart, part)
	part.Parent = workspace.AttackParts
	
	-- Visuals
	local particles = m.MakeParticlesByIntensity("Sparkles", Color3.new(0, 1, 0), intensity)
	particles.Rate *= 10
	particles.Parent = character.HumanoidRootPart
	local glow = m.MakeGlowByIntensity(Color3.new(0,0,1), intensity)
	
	
	
	-- Heal
	for i = 1, ticks do
		character.Humanoid.Health += healPerTick
		task.wait(timeBetween)
	end
	
	
	particles:Destroy()

	m.ChangeSpeed(character.Humanoid, speedLoss)
	
	m.SizeChangeStuttery(part, Vector3.zero, 0.5, 1/60)

	weld:Destroy()
	part.Anchored = true
	local boomOut = game.TweenService:Create(part, TweenInfo.new(0.5), {Size=finalSize, Transparency = 1})
	boomOut:Play()
	boomOut.Completed:Wait()
	part:Destroy()

end


return Use
