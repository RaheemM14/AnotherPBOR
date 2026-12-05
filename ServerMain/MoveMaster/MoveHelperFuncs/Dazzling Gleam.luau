
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 10
	local repeats = 15
	local speed = 40
	local delay = 0.04 -- between each projectile
	local lifetime = 30
	
	local spreadY = 12
	local spreadX = 20
	
	-- For visuals
	local intensity = 30
	
	-- Attack part properties
	local minSize = 8
	local maxSize = 11
	local data1 = {
		--Size = Vector3.new(10,10,10),
		Color = Color3.new(1, 0.811765, 0.811765),
		Transparency = 0.6,
		Material = "Neon"
	}
	local finalSize = Vector3.new(20,20,20)
	
	
	
	
	
	-- ATTACK ITSELF
	
	--local oldSpeed = character.Humanoid.WalkSpeed
	--if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	for i = 1, repeats do
		-- Travel path
		local path = m.ForwardVector(character)*speed
		
		-- Make parts
		local theSize = math.random(minSize, maxSize)
		data1["Size"] = Vector3.new(theSize,theSize,theSize)
		local part = m.MakePart("Ball", data1, lifetime)
		part.CFrame = character:GetPivot()*CFrame.new(math.random()*spreadX-spreadX/2,math.random()*spreadY-spreadY/2,-3)
		m.ApplyVelocity(part, path)
		
		-- Visuals
		local glow = m.MakeGlowByIntensity(Color3.new(0.980392, 0.843137, 1), intensity)
		glow.Parent = part
		--local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.85,0.52, 0.25), intensity, true, repeats)
		--particle.Parent = part
		
		-- Damage
		local conn conn = m.RegisterWeaponPart(character, {part}, dmg, function(hit, hitChar)
			conn:Disconnect()
			part.Anchored = true
			local boomOut = game.TweenService:Create(part, TweenInfo.new(0.5), {Size=finalSize, Transparency = 1})
			boomOut:Play()
			boomOut.Completed:Wait()
			part:Destroy()
		end)[1]
		part.Parent = workspace.AttackParts
		
		task.wait(delay)
	end

	--if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end
	
end


return Use
