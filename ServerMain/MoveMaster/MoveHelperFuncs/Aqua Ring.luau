
local m = require(script.Parent)

-- MOVE STYLE: Buff


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local healPerTick = 5
	local ticks = 30
	local timeBetween = 1
	local speedLoss = 0

	-- For visuals
	local intensity = 20
	
	local ringData = {
		AssetName = "ThinRing",
		Color = Color3.new(0.0313725, 0.839216, 1),
		Transparency = 0.8,
		Size = Vector3.new(9,9,0.8)
	}





	-- ATTACK ITSELF
	
	m.ChangeSpeed(character.Humanoid, -speedLoss)
	
	local ring1 = m.MakePart("SSP", ringData, timeBetween*ticks+10)
	ring1.CFrame = character:GetPivot()*CFrame.Angles(math.pi/3, 0, 0)
	ring1.Parent = workspace.AttackParts
	m.WeldParts(character.HumanoidRootPart, ring1)
	local ring2 = m.MakePart("SSP", ringData, timeBetween*ticks+10)
	ring2.CFrame = character:GetPivot()*CFrame.Angles(-math.pi/3, 0, 0)
	ring2.Parent = workspace.AttackParts
	m.WeldParts(character.HumanoidRootPart, ring2)
	
	-- Visuals
	local particles = m.MakeParticlesByIntensity("Sparkles", Color3.new(0, 0.12549, 0.847059), intensity)
	particles.Rate *= 3
	particles.Parent = character.HumanoidRootPart
	local glow = m.MakeGlowByIntensity(Color3.new(0,0,1), intensity)
	
	
	
	-- Heal
	for i = 1, ticks do
		character.Humanoid.Health += healPerTick
		task.wait(timeBetween)
	end
	
	
	particles:Destroy()
	glow:Destroy()
	ring1:Destroy()
	ring2:Destroy()

	m.ChangeSpeed(character.Humanoid, speedLoss)

end


return Use
