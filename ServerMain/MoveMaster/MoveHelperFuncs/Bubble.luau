
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 6
	local repeats = 13
	local speed = 70
	local delay = 0.04 -- between each projectile
	local lifetime = 30
	
	local spreadY = 4
	local spreadX = 5
	
	-- For visuals
	local intensity = 3
	
	-- Attack part properties
	local data1 = {
		Size = Vector3.new(3,3,3),
		Color = Color3.new(0.333333, 0.568627, 0.854902),
		Transparency = 0.7,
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
		local glow = m.MakeGlowByIntensity(Color3.new(0.188235, 0.164706, 0.85098), intensity)
		glow.Parent = part
		--local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.85,0.52, 0.25), intensity, true, repeats)
		--particle.Parent = part
		
		-- Damage
		m.RegisterWeaponPart(character, {part}, dmg, function(hit, hitChar)
			part:Destroy()
			m.OnHitSquares(hitChar, Color3.new(0.807843, 0.941176, 1), 2, 1)
		end)
		part.Parent = workspace.AttackParts
		
		task.wait(delay)
	end

	--if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end
	
end


return Use
