
local m = require(script.Parent)

-- MOVE STYLE: Barrage

function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 7
	local repeats = 12
	local speed = 120
	local delay = 0.05 -- between each projectile
	local lifetime = 30

	-- For visuals
	local intensity = 15

	-- Attack part properties
	local data1 = {
		AssetName = "Leaf",
		--Color = Color3.new(0.980392, 1, 0.572549),
		Size = Vector3.new(3.5,4.1,3.5),
		Transparency = 0,
		Material = "Neon"
	}
	local rotateBy = CFrame.Angles(0, 0, 0)




	-- ATTACK ITSELF

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end

	for i = 1, repeats do
		-- Travel path
		local path = m.ForwardVector(character)*speed

		-- Make parts
		data1["BrickColor"] = BrickColor.Random()
		local guy = m.MakePart("SSP", data1, lifetime)
		guy.CFrame = character:GetPivot()*CFrame.new(0,0,-3)*rotateBy
		m.ApplyVelocity(guy, path)

		-- Visuals
		--local particles = m.MakeParticlesByIntensity("WaterSplash", Color3.new(1, 1, 1), intensity, false, 1)
		--particles.Parent = guy

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			guy:Destroy()
			m.Flip(hitChar)
			m.OnHitSquares(hitChar, Color3.new(0.980392, 1, 0.572549))
		end)
		guy.Parent = workspace.AttackParts

		task.wait(delay)
	end

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
