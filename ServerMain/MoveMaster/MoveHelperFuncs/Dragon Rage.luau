
local m = require(script.Parent)

-- MOVE STYLE: Barrage


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 5
	local repeats = 15
	local speed = 70
	local delay = 0.15 -- between each projectile
	local lifetime = 30
	
	-- For visuals
	local intensity = 20
	
	-- Attack part properties
	local data1 = {
		Size = Vector3.new(1.5,1.5,1.5),
		Color = Color3.new(0.635294, 0, 1),
		Transparency = 0.3,
	}
	local data2 = {
		Size = Vector3.new(3.5,3.5,3.5),
		Color = Color3.new(0.705882, 0.25098, 0.854902),
		Transparency = 0.7,
	}
	
	
	
	
	
	-- ATTACK ITSELF
	
	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	-- colors
	local colors = {
		Color3.new(1,1,1),
		Color3.new(1, 0.133333, 0.133333),
		Color3.new(0.14902, 1, 0),
		Color3.new(1, 1, 0),
		Color3.new(0.168627, 0, 1)
	}
	-- this is for color cycling but i decided i dont want it
	--local fires = {}
	--task.spawn(function()
	--	local endAt = tick()+lifetime+5
	--	while tick()<=endAt do
	--		for i, fire:Fire in fires do
	--			if fire then
	--				fire.Color = colors[(table.find(colors, fire.Color))%#colors+1]
	--			end
	--		end
	--		task.wait(0.5)
	--	end
	--end)
	
	for i = 1, repeats do
		-- Travel path
		local path = m.ForwardVector(character)*speed
		
		-- Make parts
		local inner = m.MakePart("Ball", data1, lifetime)
		inner.CFrame = character:GetPivot()*CFrame.new(0,0,-3)
		m.ApplyVelocity(inner, path)
		local outer = m.MakePart("Ball", data2, lifetime)
		outer.CFrame = character:GetPivot()*CFrame.new(0,0,-3)
		m.ApplyVelocity(outer, path)
		
		-- Visuals
		--local glow = m.MakeGlowByIntensity(Color3.new(0.85,0.52, 0.25), intensity)
		--glow.Parent = inner
		local particle = m.MakeParticlesByIntensity("Fire", colors[math.random(1,#colors)], intensity, false, repeats)
		--table.insert(fires, particle)
		particle.Parent = inner
		
		-- Damage
		m.RegisterWeaponPart(character, {inner,outer}, dmg, function(hit, hitChar)
			m.Flip(hitChar)
			m.OnHitSquares(hitChar, Color3.new(0.211765, 0, 0.666667))
			inner:Destroy()
			outer:Destroy()
		end)
		inner.Parent = workspace.AttackParts
		outer.Parent = workspace.AttackParts
		
		task.wait(delay)
	end

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end
	
end


return Use
