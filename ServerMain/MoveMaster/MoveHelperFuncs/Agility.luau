
local m = require(script.Parent)

-- MOVE STYLE: Buff


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local increase = 0.5
	local speedLoss = 0
	local duration = 1

	-- For visuals
	local intensity = 5





	-- ATTACK ITSELF
	
	m.ChangeSpeed(character.Humanoid, -speedLoss)
	
	
	character.Humanoid.WalkSpeed += increase
	
	local particles = m.MakeParticlesByIntensity("Sparkles", Color3.new(0.345098, 0.298039, 1), intensity)
	particles.Rate *= 3
	particles.Parent = character.HumanoidRootPart
	
	task.wait(duration)
	
	
	particles:Destroy()

	m.ChangeSpeed(character.Humanoid, speedLoss)

end


return Use
