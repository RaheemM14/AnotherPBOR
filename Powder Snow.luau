
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 2
	local repeats = 20
	local speed = 70
	local delay = 0.04 -- between each projectile
	local lifetime = 30
	
	local spreadY = 4
	local spreadX = 7
	
	-- For visuals
	local intensity = 8
	
	-- Attack part properties
	local data1 = {
		AssetName = "Diamond",
		Size = Vector3.new(2,2,2),
		Color = Color3.new(0.741176, 1, 0.984314),
		Transparency = 0,
	}
	
	
	
	
	
	-- ATTACK ITSELF
	
	--local oldSpeed = character.Humanoid.WalkSpeed
	--if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	for i = 1, repeats do
		-- Travel path
		local path = m.ForwardVector(character)*speed
		
		-- Make parts
		local part = m.MakePart("Ball", data1, lifetime)
		part.CFrame = character:GetPivot()*CFrame.new(math.random()*spreadX-spreadX/2,math.random()*spreadY-spreadY/2,-4)
		m.ApplyVelocity(part, path)
		
		-- Visuals
		local glow = m.MakeGlowByIntensity(Color3.new(0.0156863, 0.85098, 0.85098), intensity)
		glow.Parent = part
		--local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.85,0.52, 0.25), intensity, true, repeats)
		--particle.Parent = part
		
		-- Damage
		m.RegisterWeaponPart(character, {part}, dmg, function(hit, hitChar)
			part:Destroy()
			m.OnHitSquares(hitChar, Color3.new(0.807843, 0.941176, 1), 1, 0.5)
			m.Flip(hitChar.HumanoidRootPart)
		end)
		part.Parent = workspace.AttackParts
		
		task.wait(delay)
	end

	--if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end
	
end


return Use
