
local m = require(script.Parent)

-- MOVE STYLE: Buff


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local healPerTick = 50
	local ticks = 8
	local timeBetween = 1
	local speedLoss = character.Humanoid.WalkSpeed

	-- For visuals
	local intensity = 20





	-- ATTACK ITSELF
	
	m.ChangeSpeed(character.Humanoid, -speedLoss)
	
	
	-- Visuals
	local particles = m.MakeParticlesByIntensity("Sparkles", Color3.new(1, 0, 0.901961), intensity)
	particles.Rate *= 10
	particles.Parent = character.HumanoidRootPart
	local particles2 = m.MakeParticlesByIntensity("Zzz", Color3.new(0.0823529, 0, 1), intensity)
	particles2.Rate *= 10
	particles.Parent = character.HumanoidRootPart
	local glow = m.MakeGlowByIntensity(Color3.new(0.698039, 0.94902, 1), intensity)
	
	
	
	-- Heal
	for i = 1, ticks do
		character.Humanoid.Health += healPerTick
		task.wait(timeBetween)
	end
	
	
	particles:Destroy()

	m.ChangeSpeed(character.Humanoid, speedLoss)
	

end


return Use
