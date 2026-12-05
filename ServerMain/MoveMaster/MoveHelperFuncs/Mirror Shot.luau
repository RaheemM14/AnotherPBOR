
local m = require(script.Parent)

-- MOVE STYLE: Storm

function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 15
	local repeats = 20
	local speed = 120
	local delay = 0.08 -- between each projectile
	local lifetime = 30

	-- For visuals
	local intensity = 30

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(3, 3, 3),
		Color = Color3.new(0.705882, 0.705882, 0.705882),
		Reflectance = 1,
		Transparency = 0
	}
	local data2 = {
		Size = Vector3.new(4, 4, 4),
		Color = Color3.new(0.705882, 0.705882, 0.705882),
		Transparency = 0.8,
		Anchored = true
	}





	-- ATTACK ITSELF
	local startAt = character:GetPivot()
	
	local indicator = m.MakePart("Ball", data2, 10)
	indicator.CFrame = startAt
	indicator.Parent = workspace.AttackParts

	for i = 1, repeats do
		-- Travel path
		local path = mouseAim*speed

		-- Make parts
		local guy = m.MakePart("Ball", data1, lifetime)
		guy.CFrame = character:GetPivot()*CFrame.Angles(0, math.random()*2*math.pi, 0)*CFrame.new(0, 0, -15)
		m.ApplyVelocity(guy, path)
		character:PivotTo(startAt*CFrame.Angles(0, math.rad(i*45), 0))

		-- Visuals
		local glow = m.MakeGlowByIntensity(Color3.new(0.984314, 1, 0.792157), intensity)
		glow.Parent = guy
		--local particle = m.MakeParticlesByIntensity("Snowflakes", Color3.new(0.776471, 0.792157, 1), intensity, false, 3)
		--particle.Parent = guy

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.Flip(hitChar)
			m.MakeExplosion(guy.Position)
			guy:Destroy()
		end)
		guy.Parent = workspace.AttackParts

		task.wait(delay)
	end
	
	indicator:Destroy()


end


return Use
