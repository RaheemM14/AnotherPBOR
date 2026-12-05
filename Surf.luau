
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 3
	local repeats = 30
	local speed = 70
	local delay = 0.08 -- between each projectile
	local lifetime = 30
	
	-- For visuals
	local intensity = 40
	
	-- Attack part properties
	local data1 = {
		Size = Vector3.new(10, 6.5, 1),
		Color = Color3.new(0.0980392, 0, 0.854902),
		Transparency = 0.3
	}
	
	
	
	
	
	-- ATTACK ITSELF
	
	--local oldSpeed = character.Humanoid.WalkSpeed
	--if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	for i = 1, repeats do
		-- Travel path
		local path = m.ForwardVector(character)*speed
		
		-- Make parts
		local part = m.MakePart("Block", data1, lifetime)
		part.CFrame = character:GetPivot()*CFrame.new(0,0,-3)*CFrame.Angles(-math.pi/2, 0, 0)
		local bg = Instance.new("BodyGyro")
		bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
		bg.CFrame = character:GetPivot()
		bg.Parent = part
		m.ApplyVelocity(part, path)
		
		-- Visuals
		--local glow = m.MakeGlowByIntensity(Color3.new(0.188235, 0.164706, 0.85098), intensity)
		--glow.Parent = part
		--local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.85,0.52, 0.25), intensity, true, repeats)
		--particle.Parent = part
		
		-- Damage
		m.RegisterWeaponPart(character, {part}, dmg, function(hit, hitChar)
			part:Destroy()
			m.Flip(hitChar.HumanoidRootPart)
		end)
		part.Parent = workspace.AttackParts
		
		task.wait(delay)
	end

	--if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end
	
end


return Use
