
local m = require(script.Parent)

-- MOVE STYLE: Barrage

function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 10
	local repeats = 3
	local speed = 90
	local delay = 0.08 -- between each projectile
	local lifetime = 30

	-- For visuals
	local intensity = 15

	-- Attack part properties
	local data1 = {
		AssetName = "Wave",
		Color = Color3.new(0.470588, 1, 0.937255)
	}
	local rotateBy = CFrame.Angles(0, 0, math.pi/2)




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
		--local particles = m.MakeParticlesByIntensity("Cuts", Color3.new(0.8, 1, 0.8), intensity, true, repeats)
		--particles.Parent = guy

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.Flip(hitChar)
			m.OnHitSquares(hitChar, Color3.new(0.698039, 0.901961, 0.878431))
		end)
		guy.Parent = workspace.AttackParts

		task.wait(delay)
	end

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
