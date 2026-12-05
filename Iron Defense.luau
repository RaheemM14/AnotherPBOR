
local m = require(script.Parent)

-- MOVE STYLE: Buff


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local increase = 3
	local speedLoss = 30
	local duration = 1

	-- For visuals
	local intensity = 20





	-- ATTACK ITSELF
	
	m.ChangeSpeed(character.Humanoid, -speedLoss)
	
	
	character.Humanoid.MaxHealth += increase
	character.Humanoid.Health += increase
	
	local particles = m.MakeParticlesByIntensity("Sparkles", Color3.new(0.847059, 0.847059, 0.847059), intensity)
	particles.Rate *= 8
	particles.Parent = character.HumanoidRootPart
	
	task.wait(duration)
	
	
	particles:Destroy()

	m.ChangeSpeed(character.Humanoid, speedLoss)

end


return Use
