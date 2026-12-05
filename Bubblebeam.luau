
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 8
	local repeats = 10
	local speed = 70
	local delay = 0.08 -- between each projectile
	local lifetime = 30
	
	-- For visuals
	local intensity = 18
	
	-- Attack part properties
	local data1 = {
		Size = Vector3.new(2.5,2.5,2.5),
		Color = Color3.new(0.854902, 0.854902, 0.854902),
		Transparency = 0,
	}
	local data2 = {
		Size = Vector3.new(5,5,5),
		Color = Color3.new(0.560784, 0.654902, 1),
		Transparency = 0.5,
	}
	local finalSize = Vector3.new(10,10,10)
	
	
	
	
	
	-- ATTACK ITSELF
	
	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	for i = 1, repeats do
		-- Travel path
		local path = m.ForwardVector(character)*speed
		
		-- Make parts
		local inner = m.MakePart("Ball", data1, lifetime)
		inner.CFrame = character:GetPivot()*CFrame.new(0,0,-7)
		m.ApplyVelocity(inner, path)
		local outer = m.MakePart("Ball", data2, lifetime)
		outer.CFrame = character:GetPivot()*CFrame.new(0,0,-7)
		local bv = m.ApplyVelocity(outer, path)[1]
		
		-- Visuals
		--local glow = m.MakeGlowByIntensity(Color3.new(0.85,0.52, 0.25), intensity)
		--glow.Parent = inner
		--local particle = m.MakeParticlesByIntensity("Fire", Color3.new(0.85,0.52, 0.25), intensity, true, repeats)
		--particle.Parent = inner
		
		-- Damage
		m.RegisterWeaponPart(character, {inner,outer}, dmg, function(hit, hitChar)
			m.Flip(hitChar)
			inner:Destroy()
			outer.Anchored = true
			bv:Destroy()
			local boomOut = game.TweenService:Create(outer, TweenInfo.new(0.5), {Size=finalSize, Transparency = 1})
			boomOut:Play()
			boomOut.Completed:Wait()
			outer:Destroy()
		end)
		inner.Parent = workspace.AttackParts
		outer.Parent = workspace.AttackParts
		
		task.wait(delay)
	end

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end
	
end


return Use
