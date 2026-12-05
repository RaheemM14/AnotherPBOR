
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 4
	local repeats = 15
	local speed = 40
	local delay = 0.04 -- between each projectile
	local lifetime = 30
	
	local spreadY = 5
	local spreadX = 10
	
	-- For visuals
	local intensity = 8
	
	-- Attack part properties
	local data1 = {
		Size = Vector3.new(7.5,7.5,7.5),
		Color = Color3.new(1, 0.811765, 0.811765),
		Transparency = 0.8,
		Material = "Neon"
	}
	
	
	
	
	
	-- ATTACK ITSELF
	
	--local oldSpeed = character.Humanoid.WalkSpeed
	--if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	for i = 1, repeats do
		-- Travel path
		local path = m.ForwardVector(character)*speed
		
		-- Make parts
		local part = m.MakePart("Ball", data1, lifetime)
		part.CFrame = character:GetPivot()*CFrame.new(math.random()*spreadX-spreadX/2,math.random()*spreadY-spreadY/2,-3)
		m.ApplyVelocity(part, path)
		
		-- Visuals
		local glow = m.MakeGlowByIntensity(Color3.new(0.980392, 0.843137, 1), intensity)
		glow.Parent = part
		--local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.85,0.52, 0.25), intensity, true, repeats)
		--particle.Parent = part
		
		-- Damage
		m.RegisterWeaponPart(character, {part}, dmg, function(hit, hitChar)
			part:Destroy()
		end)
		part.Parent = workspace.AttackParts
		
		task.wait(delay)
	end

	--if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end
	
end


return Use
