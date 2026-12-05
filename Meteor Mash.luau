
local m = require(script.Parent)

-- MOVE STYLE: Close-Range OneProjectile


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)
	
	-- SET UP VARIABLES
	
	-- Move stats
	local dmg = 120
	local speed = 130
	local maxDist = 100
	local lingerTime = 1
	
	-- For visuals
	local intensity = 75
	
	-- Attack part properties
	local data1 = {
		AssetName = "MeteorMash"
	}
	--local sideOffset = 4.8
	local rotate = CFrame.Angles(0, 0, math.pi/2)
	
	
	
	
	
	-- ATTACK ITSELF
	local startHere = character:GetPivot()


	-- Make parts
	local guy1 = m.MakePart("ServerStoragePart", data1, 20)
	guy1.CFrame = startHere*CFrame.new(0,5,0)*rotate
	local goal1 = startHere*CFrame.new(0,5,-maxDist)*rotate

	--local guy2 = m.MakePart("ServerStoragePart", data1, 20)
	--guy2.CFrame = startHere*CFrame.new(-sideOffset,0,0)*rotate
	--local goal2 = startHere*CFrame.new(-sideOffset,0,-maxDist)*rotate


	--local guy3 = m.MakePart("ServerStoragePart", data1, 20)
	--guy3.CFrame = startHere*CFrame.new(sideOffset,0,0)*rotate
	--local goal3 = startHere*CFrame.new(sideOffset,0,-maxDist)*rotate
	
	local yall = {guy1}--, guy2, guy3}

	-- Visuals
	for i, thisGuy in yall do
		--local particle = m.MakeParticlesByIntensity("Cuts", Color3.new(1, 1, 1), intensity, true, 3)
		--particle.Parent = thisGuy
		--local glow = m.MakeGlowByIntensity(Color3.new(0.384314, 0.145098, 0.819608), intensity/3)
		--glow.Parent = thisGuy
	end

	-- Damage
	local conns = m.RegisterWeaponPart(character, yall, dmg, function(hit, hitChar)
		m.Flip(hitChar)
		m.Fling(hitChar.HumanoidRootPart, 90)
		m.OnHitSquares(hitChar, Color3.new(0.639216, 0.72549, 0.666667), 5, 3, 180, 12)
	end)
	guy1.Parent = workspace.AttackParts
	--guy2.Parent = workspace.AttackParts
	--guy3.Parent = workspace.AttackParts
	
	
	-- Tweens
	local TweenService = game:GetService("TweenService")
	local tween1 = TweenService:Create(guy1, TweenInfo.new(maxDist/speed), {CFrame=goal1})
	--local tween2 = TweenService:Create(guy2, TweenInfo.new(maxDist/speed), {CFrame=goal2})
	--local tween3 = TweenService:Create(guy3, TweenInfo.new(maxDist/speed), {CFrame=goal3})
	tween1:Play()
	--tween2:Play()
	--tween3:Play()
	tween1.Completed:Wait()
	
	task.wait(lingerTime)
	
	for i, conn in conns do conn:Disconnect() end
	for i, thisGuy in yall do
		local goAway = TweenService:Create(thisGuy, TweenInfo.new(1), {Transparency = 1})
		goAway.Completed:Connect(function() thisGuy.Parent = nil task.wait(5) thisGuy:Destroy() end)
		goAway:Play()
	end
	
	
end


return Use
