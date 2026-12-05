
local m = require(script.Parent)

-- MOVE STYLE: Close-Range Pulling OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES

	-- Move stats
	local dmg = 65
	local speed = 70
	local maxDist = 60
	local lingerTime = 0
	local closeTime = 0.3
	local returnSpeed = 50
	local returnDist = 50 -- so it flies back by this much (e.g. 50 maxDist - 20 returnDist = 30 result)
	local stunDur = 0

	-- For visuals
	local intensity = 40

	-- Attack part properties
	local data1 = {
		AssetName = "Jaw",
		Material = "SmoothPlastic",
		Color = Color3.new(1, 0.501961, 0.172549),
		Size = Vector3.new(10, 8, 10),
		Anchored = true
	}
	local openOffset = 10 -- offset from the middle by this much
	local closedOffset = -0.5 -- try to make it the height divided by 4 minus 2
	local rotateLeft = CFrame.Angles(0, math.pi, math.pi/2)
	local rotateRight = CFrame.Angles(0, math.pi, -math.pi/2)





	-- ATTACK ITSELF

	local startHere = character:GetPivot()

	-- Make parts
	local guy1 = m.MakePart("ServerStoragePart", data1, 20)
	guy1.CFrame = startHere*CFrame.new(-openOffset,0,0)*rotateLeft
	local forward1 = startHere*CFrame.new(-openOffset,0,-maxDist)*rotateLeft
	local closed1 = startHere*CFrame.new(-closedOffset,0,-maxDist)*rotateLeft
	local retracted1 = startHere*CFrame.new(-closedOffset,0,-(maxDist-returnDist))*rotateLeft

	local guy2 = m.MakePart("ServerStoragePart", data1, 20)
	guy2.CFrame = startHere*CFrame.new(openOffset,0,0)*rotateRight
	local forward2 = startHere*CFrame.new(openOffset,0,-maxDist)*rotateRight
	local closed2 = startHere*CFrame.new(closedOffset,0,-maxDist)*rotateRight
	local retracted2 = startHere*CFrame.new(closedOffset,0,-(maxDist-returnDist))*rotateRight
	
	local midpoint = Instance.new("Part")
	midpoint.Transparency, midpoint.Anchored, midpoint.CanCollide = 1, true, false
	midpoint.CanTouch, midpoint.CanQuery = false, false
	midpoint.CFrame = startHere
	local forwardm = startHere*CFrame.new(0,0,-maxDist)
	-- no need for closed as it doesn't close
	local retractedm = startHere*CFrame.new(0,0,-(maxDist-returnDist))
	midpoint.Parent = workspace

	local yall = {guy1, guy2}

	-- Visuals
	for i, thisGuy in yall do
		local particle = m.MakeParticlesByIntensity("FireSparks", Color3.new(1, 0, 0), intensity, false, 2)
		particle.Parent = thisGuy
		local particle2 = m.MakeParticlesByIntensity("Fire", Color3.new(1, 0.494118, 0.2), intensity, false, 2)
		particle2.Parent = thisGuy
		local glow = m.MakeGlowByIntensity(Color3.new(1, 0.466667, 0), intensity/3)
		glow.Parent = thisGuy
	end

	-- Damage
	local bodypositions = {}
	local currentGoal = forwardm.Position
	local conns = m.RegisterWeaponPart(character, yall, dmg, function(hit, hitChar)
		local bp = Instance.new("BodyPosition")
		bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		bp.P = 20000
		bp.Position = currentGoal
		bp.Parent = hitChar.HumanoidRootPart
		table.insert(bodypositions, bp)
	end)
	guy1.Parent = workspace.AttackParts
	guy2.Parent = workspace.AttackParts


	-- Tweens
	local TweenService = game:GetService("TweenService")
	local tween1 = TweenService:Create(guy1, TweenInfo.new(maxDist/speed), {CFrame=forward1})
	local tween2 = TweenService:Create(guy2, TweenInfo.new(maxDist/speed), {CFrame=forward2})
	local tweenm = TweenService:Create(midpoint, TweenInfo.new(maxDist/speed), {CFrame=forwardm})
	tween1:Play()
	tween2:Play()
	tweenm:Play()
	local forwardDone = false
	tweenm.Completed:Connect(function() forwardDone = true end)
	while forwardDone==false do
		for i, bp in bodypositions do
			bp.Position = currentGoal
		end
		task.wait(0.05)
	end
	for i, bp in bodypositions do
		bp.Position = currentGoal
	end
	
	
	task.wait(lingerTime)
	for i, bp in bodypositions do
		bp.Position = currentGoal
	end
	
	
	local closing1 = TweenService:Create(guy1, TweenInfo.new(closeTime), {CFrame=closed1})
	local closing2 = TweenService:Create(guy2, TweenInfo.new(closeTime), {CFrame=closed2})
	closing1:Play()
	closing2:Play()
	closing1.Completed:Wait()
	currentGoal = retractedm.Position
	
	local returning1 = TweenService:Create(guy1, TweenInfo.new(returnDist/returnSpeed), {CFrame=retracted1})
	local returning2 = TweenService:Create(guy2, TweenInfo.new(returnDist/returnSpeed), {CFrame=retracted2})
	local returningm = TweenService:Create(midpoint, TweenInfo.new(returnDist/returnSpeed), {CFrame=retractedm})
	returning1:Play()
	returning2:Play()
	returningm:Play()
	local comingBackDone = false
	returningm.Completed:Connect(function() comingBackDone = true end)
	while comingBackDone==false do
		for i, bp in bodypositions do
			bp.Position = currentGoal
		end
		task.wait(0.05)
	end
	for i, bp in bodypositions do
		bp.Position = currentGoal
	end

	for i, conn in conns do conn:Disconnect() end
	for i, thisGuy in yall do
		local goAway = TweenService:Create(thisGuy, TweenInfo.new(1), {Transparency = 1})
		goAway.Completed:Connect(function() thisGuy.Parent = nil task.wait(5) thisGuy:Destroy() end)
		goAway:Play()
	end
	
	task.wait(stunDur)
	for i, bp in bodypositions do
		bp:Destroy()
	end


end


return Use
