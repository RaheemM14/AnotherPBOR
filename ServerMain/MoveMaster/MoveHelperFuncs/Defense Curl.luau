
local m = require(script.Parent)

-- MOVE STYLE: Buff


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local increase = 5
	local speedLoss = 0
	local duration = 1

	local stunDur = 5

	-- For visuals
	local intensity = 10

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(10,10,10),
		Color = Color3.new(1, 1, 1),
		Transparency = 0.1,
		Material = "Slate",
		Massless = false,
		CanCollide = true
	}





	-- ATTACK ITSELF
	
	m.ChangeSpeed(character.Humanoid, -speedLoss)
	
	
	character.Humanoid.MaxHealth += increase
	character.Humanoid.Health += increase
	
	
	local hitbox = m.MakePart("Ball", data1, 10)
	hitbox.CFrame = character:GetPivot()
	m.WeldParts(character.HumanoidRootPart, hitbox)
	m.RegisterWeaponPart(character, {hitbox}, 0, function(hit, hitChar)
		hitbox:Destroy()
		m.Flip(hitChar.HumanoidRootPart)
		m.StatusEffectStun(hitChar, Color3.new(1,1,1), stunDur)
	end)
	hitbox.Parent = workspace.AttackParts
	
	
	local particles = m.MakeParticlesByIntensity("Sparkles", Color3.new(0.847059, 0.847059, 0.847059), intensity)
	particles.Rate *= 3
	particles.Parent = character.HumanoidRootPart
	
	task.wait(duration)
	
	if hitbox then hitbox:Destroy() end
	
	particles:Destroy()

	m.ChangeSpeed(character.Humanoid, speedLoss)

end


return Use
