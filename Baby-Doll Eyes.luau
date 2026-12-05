
local m = require(script.Parent)

-- MOVE STYLE: OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 0
	local speed = 80
	local lifetime = 30
	
	local stunDur = 3
	
	local frontOffset = 100

	-- For visuals
	local intensity = 3

	-- Attack part properties
	local data1 = {
		Color = Color3.new(0.952941, 0.709804, 1),
		Size = Vector3.new(4.5, 4.5, 4.5),
		Transparency = 0.4
	}
	local stunColor = Color3.new(0.980392, 0.741176, 1)
	local rotateBy = CFrame.Angles(math.pi/4, math.pi/4, math.pi/4)





	-- ATTACK ITSELF

	local path = m.ForwardVector(character)*-speed

	-- Make parts
	local guy = m.MakePart("Block", data1, lifetime)
	guy.CFrame = character:GetPivot()*CFrame.new(0,0,-frontOffset)*CFrame.lookAt(Vector3.zero, path).Rotation*rotateBy

	-- Visuals
	local faces = {"Top", "Bottom", "Left", "Right", "Front", "Back"}
	for i, face in faces do
		local decal = Instance.new("Decal")
		decal.Face = face
		decal.Texture = "rbxassetid://130218875756533"
		decal.Parent = guy
	end
	--local particle = m.MakeParticlesByIntensity("Skulls", Color3.new(0.662745, 0.352941, 0.67451), intensity)
	--particle.Parent = guy
	--local particle2 = m.MakeParticlesByIntensity("FireSparks", Color3.new(0.67451, 0.184314, 0.184314), intensity/2)
	--particle2.Parent = guy
	--local glow = m.MakeGlowByIntensity(Color3.new(0.67451, 0.521569, 0.156863), intensity)
	--glow.Parent = guy


	-- Damage
	m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		m.StatusEffectStun(hitChar, stunColor, stunDur)
		guy:Destroy()
	end)
	guy.Parent = workspace.AttackParts


	-- Launching
	m.ApplyVelocity(guy, path)



end


return Use
