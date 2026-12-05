
local m = require(script.Parent)

-- MOVE STYLE: Buff


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number, hitScanResult)

	-- SET UP VARIABLES
	
	-- stuff you have to change on the client if you want to adjust it
	local length = 200
	local thickness = 8

	-- Move stats
	local damage = 100
	local headshotDmg = 50

	-- For visuals
	local intensity = 35

	-- Attack part properties
	local data1 = {
		Size = Vector3.new(thickness/4,thickness/4,length),
		Color = Color3.new(0.729412, 0.729412, 0.729412),
		Transparency = 0.1,
		Material = "Neon",
		Anchored = true
	}
	local datahit = {
		Size = Vector3.zero,
		Color = Color3.new(0.690196, 0.690196, 0.690196),
		Transparency = 0.1,
		Material = "Neon",
		Anchored = true
	}
	local headshotColor = Color3.new(1, 0.537255, 0.537255)
	local finalSize = Vector3.new(10,10,10)





	-- ATTACK ITSELF
	local start = character:GetPivot().Position
	local fin:Vector3 = hitScanResult.MousePos
	
	local indicator = m.MakePart("Block", data1, 10)
	indicator.CFrame = CFrame.lookAt(start, fin)*CFrame.new(0,0,-length/2)
	local particles = m.MakeParticlesByIntensity("Sparkles", Color3.new(0.7,0.7,0.7), intensity, true)
	particles.Rate *= 5
	particles.Parent = indicator
	indicator.Parent = workspace.AttackParts
	
	
	-- handling who got hit
	local hitCharacters = {} -- {CFrame = CFrame.new(), Character = charactergoeshere, Headshot = false}
	local alreadySeen = {}
	for i, raycastResult in hitScanResult.RaycastResults do
		local hit = raycastResult
		if not alreadySeen[hit.Parent] and hit.Parent:FindFirstChild("Humanoid") then
			table.insert(hitCharacters,
				{CFrame = hit.CFrame, Character = hit.Parent, Headshot = (hit.Name=="Head")})
			alreadySeen[hit.Parent] = true
		end
	end
	
	for i, hitCharInfo in hitCharacters do
		-- hitCharInfo = {CFrame = CFrame.new(), Character = charactergoeshere, Headshot = false}
		
		-- Create the hit effect
		local hitEffect = m.MakePart("Ball", datahit, 20)
		if hitCharInfo.Headshot then hitEffect.Color = headshotColor end
		hitEffect.CFrame = hitCharInfo.CFrame
		
		local growing = game.TweenService:Create(hitEffect, TweenInfo.new(1), {Size=finalSize, Transparency=1})
		growing:Play()
		growing.Completed:Connect(function() hitEffect:Destroy() end)
		
		hitEffect.Parent = workspace.AttackParts
		
		-- Dealing damage
		hitCharInfo.Character.Humanoid.Sit = true
		hitCharInfo.Character.Humanoid:TakeDamage(damage+(hitCharInfo.Headshot and headshotDmg or 0))
		
		-- Headshot particles
		if hitCharInfo.Headshot then
			m.OnHitSquares(hitCharInfo.Character, headshotColor, 3, 1, 180)
		end
	end
	

	
	
	local fadeOut = game.TweenService:Create(indicator, TweenInfo.new(0.5, Enum.EasingStyle.Linear),
		{Transparency = 1, Size = Vector3.new(0, 0, length)})
	fadeOut:Play()
	fadeOut.Completed:Wait()
	
	
	indicator:Destroy()

end


return Use
