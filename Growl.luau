
local m = require(script.Parent)

-- MOVE STYLE: Barrage

function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 0
	local repeats = 3
	local speed = 85
	local delay = 0.15 -- between each projectile
	local lifetime = 30

	-- For visuals
	local intensity = 5

	-- Attack part properties
	local data1 = {
		AssetName = "ThinRing",
		Color = Color3.new(1, 0.952941, 0.705882),
		Size = Vector3.new(7,1.4,7),
		Transparency = 0.6
	}
	local rotateBy = CFrame.Angles(math.pi/2, 0, 0)




	-- ATTACK ITSELF

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end

	for i = 1, repeats do
		-- Travel path
		local path = m.ForwardVector(character)*speed

		-- Make parts
		local guy = m.MakePart("SSP", data1, lifetime)
		guy.CFrame = character:GetPivot()*CFrame.new(0,0,-7)*rotateBy
		m.ApplyVelocity(guy, path)

		-- Visuals
		--local particles = m.MakeParticlesByIntensity("WaterSplash", Color3.new(1, 1, 1), intensity, false, 1)
		--particles.Parent = guy

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.Flip(hitChar)
		end)
		guy.Parent = workspace.AttackParts

		task.wait(delay)
	end

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
