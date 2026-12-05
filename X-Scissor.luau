
local m = require(script.Parent)

-- MOVE STYLE: FusionBolt


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 80
	local duration = 1
	
	local offset = CFrame.new(0, 0, -3)
	
	-- For visuals
	local intensity = 30
	
	-- Attack part properties
	local data1 = {
		AssetName = "X",
		Color = Color3.new(0.34902, 1, 0),
		Size = Vector3.new(7,7,2.2)
	}
	local finalSize = Vector3.new(18,18,6)
	local rotateBy = CFrame.Angles(0, 0, 0)
	
	
	
	
	
	-- ATTACK ITSELF
	
	local guy = m.MakePart("SSP", data1, duration+5)
	guy.CFrame = character:GetPivot()*offset*rotateBy
	
	-- Visuals
	local glow = m.MakeGlowByIntensity(Color3.new(0.603922, 0.85098, 0.32549), intensity)
	glow.Parent = guy
	local particle = m.MakeParticlesByIntensity("Cuts", Color3.new(1, 0.882353, 0), intensity, true)
	particle.Parent = guy


	local conn = m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		guy:Destroy()
		m.MakeExplosion(hit.Position)
		m.OnHitSquares(hitChar, Color3.new(0.376471, 1, 0.427451), 4, 2)
	end)[1]
	
	-- Add the part to the workspace
	guy.Parent = workspace.AttackParts
	m.WeldParts(character.HumanoidRootPart, guy)
	
	task.wait(duration)
	
	conn:Disconnect()
	task.spawn(function()
		local endAt = tick()+0.5
		while tick()<endAt do
			guy.Transparency = (endAt-tick())*2
			task.wait()
		end
	end)
	m.SizeChangeStuttery(guy, finalSize, 0.5)
	guy:Destroy()
	
end


return Use
