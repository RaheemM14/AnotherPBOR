
local m = require(script.Parent)

-- MOVE STYLE: Barrage

function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 4
	local repeats = 12
	local speed = 85
	local delay = 0.05 -- between each projectile
	local lifetime = 30
	local heal = 4

	-- For visuals
	local intensity = 18

	-- Attack part properties
	local data1 = {
		AssetName = "Seed",
		Color = Color3.new(0.6, 1, 0.415686),
		Size = Vector3.new(4,2,2),
		Transparency = 0
	}
	local rotateBy = CFrame.Angles(0, 0, 0)




	-- ATTACK ITSELF

	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end
	
	local healParticle = m.MakeParticlesByIntensity("Sparkles", Color3.new(0,1,0), intensity)
	game.Debris:AddItem(healParticle, 60)
	healParticle.Rate = 0
	healParticle.Parent = character.HumanoidRootPart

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
			guy:Destroy()
			m.Flip(hitChar)
			m.OnHitSquares(hitChar, Color3.new(0.745098, 1, 0.537255), 1)
			character.Humanoid.Health += heal
			healParticle:Emit(6)
		end)
		guy.Parent = workspace.AttackParts

		task.wait(delay)
	end

	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
