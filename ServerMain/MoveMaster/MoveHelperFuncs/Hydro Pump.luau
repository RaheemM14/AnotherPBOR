
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 5
	local repeats = 22
	local speed = 70
	local delay = 0.08 -- between each projectile
	local lifetime = 30
	
	-- For visuals
	local intensity = 40
	
	-- Attack part properties
	local data1 = {
		--Size = Vector3.new(4,4,4),
		--Color = Color3.new(0.333333, 0.568627, 0.854902),
		Transparency = 0.1,
	}
	local minSize = 4
	local maxSize = 6.5
	local colors = {
		Color3.new(0.129412, 0.403922, 1),
		Color3.new(0.364706, 0.619608, 1),
		Color3.new(0.521569, 0.552941, 1),
		Color3.new(0.576471, 0.780392, 1),
		Color3.new(0.756863, 0.882353, 1)
	}
	
	
	
	
	
	-- ATTACK ITSELF
	
	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	for i = 1, repeats do
		-- Travel path
		local path = m.ForwardVector(character)*speed
		
		-- Make parts
		local thisSize = math.random()*(maxSize-minSize)+minSize
		data1["Size"] = Vector3.new(thisSize, thisSize, thisSize)
		data1["Color"] = colors[math.random(1,#colors)]
		local part = m.MakePart("Ball", data1, lifetime)
		part.CFrame = character:GetPivot()*CFrame.new(0,0,-7)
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

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end
	
end


return Use
