
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 10
	local repeats = 15
	local speed = 40
	local lifetime = 10
	
	-- For visuals
	local intensity = 60
	
	-- Attack part properties
	local data1 = {
		Size = Vector3.new(4,4,4),
		Color = Color3.new(1, 0, 0),
		Material = "Neon"
	}
	
	
	
	
	
	-- ATTACK ITSELF
	
	--local oldSpeed = character.Humanoid.WalkSpeed
	--if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	for i = 1, repeats do
		-- Travel path
		-- note to self: consider doing i/repeats instead of math.random()
		local path = (CFrame.new(character:GetPivot().Position)*CFrame.Angles(0,2*math.pi*math.random(),0)).LookVector*speed
		
		-- Make parts
		local part = m.MakePart("Ball", data1, lifetime)
		part.CFrame = character:GetPivot()
		--m.ApplyVelocity(part, path)
		part.AssemblyLinearVelocity = path
		
		-- Visuals
		local glow = m.MakeGlowByIntensity(Color3.new(1, 0, 0), intensity/3)
		glow.Parent = part
		--local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.85,0.52, 0.25), intensity, true, repeats)
		--particle.Parent = part
		
		-- Damage
		m.RegisterWeaponPart(character, {part}, dmg, function(hit, hitChar)
			m.Flip(hitChar)
			m.OnHitSquares(hitChar, Color3.new(0.815686, 1, 0.690196))
		end)
		part.Parent = workspace.AttackParts
		
		task.wait(delay)
	end

	--if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end
	
end


return Use
