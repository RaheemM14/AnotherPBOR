
local m = require(script.Parent)

-- MOVE STYLE: Barrage

function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 20
	local repeats = 15
	local speed = 120
	local delay = 0.02 -- between each projectile
	local lifetime = 30
	
	local stunAfter = 2

	-- For visuals
	local intensity = 75/repeats

	-- Attack part properties
	local data1 = {
		AssetName = "Root",
		Size = Vector3.new(27, 13.5, 21.5)
	}
	local rotateBy = CFrame.Angles(0,0,0)




	-- ATTACK ITSELF

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end

	for i = 1, repeats do
		-- Travel path
		local path = m.ForwardVector(character)*speed

		-- Make parts
		local guy = m.MakePart("SSP", data1, lifetime)
		guy.CFrame = character:GetPivot()*CFrame.new(0,0,-7)*rotateBy*CFrame.Angles(0, math.pi*(math.random(0,3))/2, 0)
		m.ApplyVelocity(guy, path)

		-- Visuals
		local glow = m.MakeGlowByIntensity(Color3.new(0.415686, 0.635294, 0.168627), intensity)
		glow.Parent = guy

		-- Damage
		m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
			m.Flip(hitChar)
			m.OnHitSquares(hitChar, Color3.new(0.584314, 0.321569, 0.0588235))
		end)
		guy.Parent = workspace.AttackParts

		task.wait(delay)
	end
	
	local smoke = m.StatusEffectExhaustion(character)
	task.wait(stunAfter)
	smoke:Destroy()

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
