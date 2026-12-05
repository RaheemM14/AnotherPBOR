
local m = require(script.Parent)

-- MOVE STYLE: Earthquake


function Use(plr:Player, character:Model, mouseAim:Vector3, useCounter:number, usedAtTick:number)

	-- SET UP VARIABLES
	
	local strength = math.random(3,10)

	-- Move stats
	local dmg = strength*15
	local expandTime = 0.1+strength/30
	local lingerTime = 0.8

	-- For visuals
	local intensity = 55

	-- Attack part properties
	local data1 = {
		Size = Vector3.zero,
		Color = Color3.new(0.764706, 0.462745, 0.0901961),
		Anchored = true,
		Material = "Slate"
	}
	local size = strength*8
	local fullSize = Vector3.new(size, 0.2, size)





	-- ATTACK ITSELF
	
	local oldSpeed = character.Humanoid.WalkSpeed
	if oldSpeed~=0 then m.SetSpeed(character, 0) end


	-- Make parts
	local guy = m.MakePart("Block", data1, expandTime+lingerTime+5)
	guy.CFrame = CFrame.new((character:GetPivot() * CFrame.new(0, -4, 0)).Position)
	
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Top
	local text = Instance.new("TextLabel")
	text.Size = UDim2.new(1,0,1,0)
	text.TextScaled = true
	text.BackgroundTransparency = 1
	text.Font = Enum.Font.Highway
	text.TextColor3 = Color3.new(1,0,0)
	text.TextStrokeColor3 = Color3.new(0,0,0)
	text.TextStrokeTransparency = 0
	text.Text = strength
	text.Parent = gui
	gui.Parent = guy

	-- Visuals

	-- Damage
	m.RegisterWeaponPart(character, {guy}, dmg, function(hit, hitChar)
		guy.Parent = nil
		m.MakeExplosion(hit.Position, strength*6)
		m.Flip(hitChar.HumanoidRootPart)
	end)
	guy.Parent = workspace.AttackParts

	-- Growing
	local stillGrowing = true
	task.spawn(function()
		while stillGrowing do
			guy.CFrame = CFrame.new((character:GetPivot() * CFrame.new(0, -4, 0)).Position)
			task.wait(0.05)
		end
	end)
	m.SizeChangeStuttery(guy, fullSize, expandTime)
	stillGrowing = false
	
	task.wait(lingerTime)
	guy:Destroy()


	if oldSpeed~=0 then m.SetSpeed(character, oldSpeed) end

end


return Use
