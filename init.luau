
local Players = game.Players
local Debris = game.Debris
local TweenService = game.TweenService
local mouseAimFunc = game.ReplicatedStorage.MouseAimFunction
local AttackParts = workspace.AttackParts
local ServerStorage = game.ServerStorage
local AttackFX = ServerStorage.AttackFX
local AttackModels = ServerStorage.AttackModels
local attackFunctions


-- template data for attacks' styleData dictionaries
-- (used with ReconcileTable to ensure all data is filled in)

-- optional and involved in hit effects (so most of the time, doesn't need to be defined)
--HitSquareAmount=nil,HitSquareSize=nil,HitSquareRotation=nil,
--HitSquareFling=nil,HitSquareColor=nil,
--OnCreateFunc=nil, OnTerrainHitFunc=nil

local defaultServerStorageBarrageStyleData = {
	-- necessary/highly recommended
	-- (note: by default, inner is the color of the asset)
	AssetName="DontUseThisOne", Inner={Color3.new(1,1,1)}, Size="Medium", SizeMulti=1,
	RepeatAmount=1, Delay=0.08, UserSpeedMulti=0, Windup=0, ColorMode="Sequence", ColorWait=1,
	ForceCharacterAim = true,

	-- optional
	DoGlow=false, DoParticles=false, ParticleName = "DontUseThisOne", VisualsColor={Color3.new(1,1,1)}, DoFade=false,
	VisualsColorMode = "Sequence", DestroyOnHit = true,
}
local defaultOneBarrageStyleData = {
	-- necessary/highly recommended
	Inner={Color3.new(1,1,1)}, InnerT=0.3, Size="Medium", SizeMulti=1,
	Shape="Ball", RepeatAmount=1, Delay=0.08, UserSpeedMulti=0, Windup=0, ColorMode="Sequence",
	ColorWait=1, ForceCharacterAim = true,

	-- optional
	DoGlow=false, DoParticles=false, ParticleName = "DontUseThisOne", VisualsColor={Color3.new(1,1,1)}, DoFade=false,
	VisualsColorMode = "Sequence", DestroyOnHit = true,
}
local defaultTwoBarrageStyleData = {
	-- necessary/highly recommended
	Inner={Color3.new(1,1,1)}, Outer={Color3.new(1,1,1)}, InnerT=0.3, OuterT=0.7, Size="Medium",
	SizeMulti=1, ShapeI="Ball",  ShapeO="Ball", RepeatAmount=1, Delay=0.08, UserSpeedMulti=0,
	Windup=0, ColorMode="Sequence", ColorWait=1, ForceCharacterAim = true,

	-- optional
	DoGlow=false, DoParticles=false, ParticleName = "DontUseThisOne", VisualsColor={Color3.new(1,1,1)}, DoFade=false,
	VisualsColorMode = "Sequence", DestroyOnHit = true,
}
local defaultRushStyleData = {
	-- necessary/highly recommended
	Inner={Color3.new(1,1,1)}, InnerT=0.4, Size="Medium", SizeMulti=1, Shape="Ball",
	PartsPerSecond=10, Duration=2, ColorMode="Sequence", ColorWait=1, ForceCharacterAim = true,

	-- optional
	DoGlow=false, DoParticles=false, ParticleName = "DontUseThisOne", VisualsColor={Color3.new(1,1,1)}, DoFade=false,
	VisualsColorMode = "Sequence", DestroyOnHit = false,
}
local defaultFusionBoltStyleData = {
	-- necessary/highly recommended
	Inner={Color3.new(1,1,1)}, InnerT=0.4, Size="Medium", SizeMulti=1, Shape="Ball",
	Duration=2, ColorMode="Sequence", ColorWait=1, ForceCharacterAim = true,

	-- optional
	DoGlow=false, DoParticles=false, ParticleName = "DontUseThisOne", VisualsColor={Color3.new(1,1,1)}, DoFade=false,
	VisualsColorMode = "Sequence", DestroyOnHit = false,
}
local defaultEarthPowerStyleData = {
	-- necessary/highly recommended
	Inner={Color3.new(1,1,1)}, InnerT=0, Size="Medium", SizeMulti=1,
	RepeatAmount=12, Delay=0.1, UserSpeedMulti=1, ColorMode="Sequence", ColorWait=1,
	Origin={{-10, 10},{-2, -2},{-10, 10}},

	-- optional
	DoGlow=false, DoParticles=false, ParticleName = "DontUseThisOne", VisualsColor={Color3.new(1,1,1)}, DoFade=false,
	VisualsColorMode = "Sequence", DestroyOnHit = true,
}
local defaultPAMeleeStyleData = {
	-- necessary/highly recommended
	Inner={Color3.new(1,1,1)}, Outer={Color3.new(1,1,1)}, InnerT=0.3, OuterT=0.7, Size="Medium",
	SizeMulti=1, ShapeI="Block",  ShapeO="Block", Duration=1.5, UserSpeedMulti=1.5,
	ColorMode="Sequence", ColorWait=1,

	-- optional
	DoGlow=false, DoParticles=false, ParticleName = "DontUseThisOne", VisualsColor={Color3.new(1,1,1)}, DoFade=false,
	VisualsColorMode = "Sequence", DestroyOnHit = false,
}
local defaultPunchStyleData = {
	-- necessary/highly recommended
	Inner={Color3.new(1,1,1)}, InnerT=0, Size="Medium", SizeMulti=1,
	Duration=2, UserSpeedMulti=0, Shape="Ball", ColorMode="Sequence", ColorWait=1,

	-- optional
	DoGlow=false, DoParticles=false, ParticleName = "DontUseThisOne", VisualsColor={Color3.new(1,1,1)}, DoFade=false,
	VisualsColorMode = "Sequence", DestroyOnHit = true,
}
local defaultBlizzardStyleData = {
	-- necessary/highly recommended
	Inner={Color3.new(1,1,1)}, InnerT=0, Size="Huge", SizeMulti=1,
	RepeatAmount=12, Delay=0.1, UserSpeedMulti=1, ColorMode="Sequence", ColorWait=1,
	ForceCharacterAim = false,

	-- optional
	DoGlow=false, DoParticles=false, ParticleName = "DontUseThisOne", VisualsColor={Color3.new(1,1,1)}, DoFade=false,
	VisualsColorMode = "Sequence", DestroyOnHit = true,
}
local defaultRockSlideStyleData = {
	-- necessary/highly recommended
	Inner={Color3.new(1,1,1)}, InnerT=0, Size="Medium", SizeMulti=1,
	RepeatAmount=4, UserSpeedMulti=1, Shape="Ball", ColorMode="Sequence", ColorWait=1,

	-- optional
	DoGlow=false, DoParticles=false, ParticleName = "DontUseThisOne", VisualsColor={Color3.new(1,1,1)}, DoFade=false,
	VisualsColorMode = "Sequence", DestroyOnHit = true,
}
local defaultOneHitAoeStyleData = {
	-- necessary/highly recommended
	Inner={Color3.new(1,1,1)}, InnerT=0, Size="Medium", SizeMulti=1,
	ExpansionTime=0.6, TotalTime=1.2, UserSpeedMulti=0, Shape="Ball", ColorMode="Sequence", ColorWait=1,

	-- optional
	DoGlow=false, DoParticles=false, ParticleName = "DontUseThisOne", VisualsColor={Color3.new(1,1,1)}, DoFade=false,
	VisualsColorMode = "Sequence", DestroyOnHit = true,
}


-- particle assets
local particles = {}
for i, child in AttackFX:GetChildren() do
	particles[child.Name] = child.Value
end
-- used in MakeParticles function (just gets the asset)



-- less painful way for me to do size of parts
local sizes = {
	Small = {InnerSize=Vector3.new(1,1,1), OuterSize=Vector3.new(2.5,2.5,2.5), Intensity=3},
	Medium = {InnerSize=Vector3.new(2,2,2), OuterSize=Vector3.new(4,4,4), Intensity=5},
	Large = {InnerSize=Vector3.new(3,3,3), OuterSize=Vector3.new(6,6,6), Intensity=8},
	Huge = {InnerSize=Vector3.new(7,7,7), OuterSize=Vector3.new(10,10,10), Intensity=20},
}
local sizeMultis = {
	ServerStorageBarrage=2,
	OneBarrage=2,
	TwoBarrage=1,
	Rush=2.5,
	FusionBolt=3,
	EarthPower=0.75,
	PAMelee=1.3,
	Punch=1.3,
	RockSlide=3.5,
	Blizzard=2,
}
-- see FillInSize function for more details




-- helpful
local function DeepCopyTable(t)
	local copy = {}
	for key, value in pairs(t) do
		if type(value) == "table" then
			copy[key] = DeepCopyTable(value)
		else
			copy[key] = value
		end
	end
	return copy
end
local function ReconcileTable(target, template)
	-- essentially, if the target is lacking a key that the template has, then
	-- it takes on the value in the template

	-- make visualscolor into innercolor if it doesnt exist (so it doesnt just become white lol)
	local setVisualsColor, setVisualsColorMode=false, false
	if not target.VisualsColor then setVisualsColor=true end
	if not target.VisualsColorMode then setVisualsColorMode=true end
	
	for k, v in pairs(template) do
		
		-- make all non-arrays into arrays (like the color array for example)
		--print(k.." maps to a "..type(v).." in template")
		--print(k.." maps to a "..type(target[k]).." in target")
		if type(v)=="table" and type(target[k])~="table" then
			--print(k.." corrected to a table")
			target[k] = {target[k]}
		end
		-- make all brickcolors into color3s
		if type(target[k])=="table" then
			for i, thisColor in target[k] do
				if typeof(thisColor)=="BrickColor" then
					--print(k.." corrected to a Color3")
					target[k][i] = thisColor.Color
				end
			end
		else
			if typeof(target[k])=="BrickColor" then
				--print(k.." corrected to a Color3")
				target[k] = target[k].Color
			end
		end
		
		if target[k] == nil then
			if type(v) == "table" then
				target[k] = DeepCopyTable(v)
			else
				target[k] = v
			end
		elseif type(target[k]) == "table" and type(v) == "table" then
			ReconcileTable(target[k], v)
		end
	end
	
	-- setting visualscolor into innercolor
	if setVisualsColor then target.VisualsColor=target.Inner end
	if setVisualsColorMode then target.VisualsColorMode=target.ColorMode end
end

attackFunctions = {
	
	
	
	
	
	
	
	
	------------------------------ DAMAGE REGISTER FUNCTIONS ------------------------------
	
	-- Makes an array of parts deal damage when touched, and RETURNS their Touched events as an array.
	-- owner is the user's character. parts is the array of parts to make deal damage.
	-- dmg is the damage to deal.
	-- onHitFunc is called when you hit the target. onTerrainHitFunc is upon hitting non-player parts.
	-- repeatedHit is true if this event can be spammed on the same person over and over (continuous hit).
	RegisterWeaponPart = function(owner:Model, parts, dmg:number, onHitFunc, onTerrainHitFunc, repeatedHit:boolean)
		if repeatedHit==nil then repeatedHit = false end
		local hitAlready = {[workspace.AttackParts] = true, [owner]=true}
		local conns = {}
		for i, part in parts do
			if not part:IsA("BasePart") then continue end
			table.insert(conns, part.Touched:Connect(function(hit)
				local char = hit.Parent
				-- if no character, or already hit, or has no humanoid to damage
				if not char or hitAlready[char] then return end
				if not repeatedHit then
					hitAlready[char] = true -- so that it doesn't re-trigger during findfirstchild
				end
				
				-- Determine if it's a player, or a piece of terrain
				if char:FindFirstChild("Humanoid") then
					char.Humanoid.Health -= dmg
					if onHitFunc then onHitFunc(hit, char) end
				elseif onTerrainHitFunc and hit.Anchored==true then
					onTerrainHitFunc(hit)
				end
				
			end))
		end
		return conns
	end,
	
	
	
	
	
	
	
	------------------------------ VISUAL FUNCTIONS ------------------------------

	-- Returns a ParticleEmitter with the specified color, and Lifetime, Speed, Size dependent on
	-- the provided intensity.
	-- The name string determines the ID of the emitter, taken from ServerStorage > AttackFX.
	-- If the name is "Fire" then you get a Fire object instead of a ParticleEmitter object.
	-- dontMove is false by default. If set to true, it will make particles stand still (good for
	-- the Cuts particle), or make the fire 0 heat (it won't rise).
	-- rateDivide divides the rate by that much. Good for if you have lots of parts, to prevent
	-- having like 8 particles with massive rate amounts. (For fire, it reduces the size.)
	MakeParticlesByIntensity = function(name:string, color:Color3, intensity:number, dontMove:boolean, rateDivide:number)
		if type(color)=="table" then color = color[1] end
		if not rateDivide then rateDivide = 1 end
		if name=="Fire" then
			local fire = Instance.new("Fire")
			fire.Color, fire.SecondaryColor = color, Color3.fromRGB(139, 80, 55)
			fire.Size = (5+intensity/3.5)/(0.2*rateDivide+0.8)
			fire.Heat = math.max(0, -3+intensity*2)
			if dontMove then fire.Heat = 0 end
			return fire
			-- at 5 particle intensity (min-ish):
			-- 7 heat
			-- 6.428571428571429 size
			-- at 100 particle intensity (max-ish):
			-- 197 heat
			-- 33.57142857142857 size
		else
			if not particles[name] then warn("Particle doesn't exist!: "..name) return end

			local emitter = Instance.new("ParticleEmitter")
			emitter.Rate = 10/rateDivide
			emitter.Transparency = NumberSequence.new(0.2)
			emitter.SpreadAngle = Vector2.new(360, 360)
			emitter.RotSpeed = NumberRange.new(-90, 90)
			emitter.Color = ColorSequence.new(color)
			emitter.Texture = particles[name]

			emitter.Lifetime = NumberRange.new(0.5+intensity/150)
			emitter.Speed = NumberRange.new(1+math.min(intensity, 50)/6)
			emitter.Size = NumberSequence.new(1+intensity/18)

			if dontMove then
				emitter.RotSpeed = NumberRange.new(0)
				emitter.Speed = NumberRange.new(0)
				emitter.Lifetime = NumberRange.new(0.4)
				emitter.Rate = 30/rateDivide
			end
			if name=="Sparkles" then emitter.Size=NumberSequence.new(0.7+intensity/36) end
			return emitter
			-- at 5 particle strength (min-ish):
			-- 0.5333333333333333 lifetime
			-- 1.8333333333333335 speed
			-- 1.2777777777777777 size
			-- at 100 particle strength (max-ish):
			-- 1.1666666666666665 lifetime
			-- 9.333333333333334 speed
			-- 6.555555555555555 size
		end
	end,

	-- Returns a PointLight with the specified color, and Range dependent on the provided intensity.
	MakeGlowByIntensity = function(color:Color3, intensity:number):PointLight
		if typeof(color)=="table" then color = color[1] end
		local glow = Instance.new("PointLight")
		glow.Brightness = 3+intensity/8
		glow.Color = color
		glow.Range = 7.5+intensity/2.5

		Debris:AddItem(glow, 30)
		return glow
		-- at 3 particle strength (min-ish):
		-- 8 range
		-- at 15 particle strength (max-ish):
		-- 15 range
	end,


	-- Returns a ParticleEmitter with the specified PROPERTIES (in a dictionary).
	-- The name string determines the ID of the emitter, taken from ServerStorage > AttackFX.
	-- If the name is "Fire" then you get a Fire object instead of a ParticleEmitter object.
	--
	-- Provide these properties:
	-- Fire: Color, SecondaryColor, Size, Heat
	-- ParticleEmitter: Rate (number), Transparency (NumberSequence), SpreadAngle (Vector2),
	--      RotSpeed (NumberRange), Color (ColorSequence), Lifetime (NumberRange),
	--      Speed (NumberRange), Size (NumberSequence)
	MakeParticlesByProperties = function(name:string, properties)
		local thing
		if name=="Fire" then
			thing = Instance.new("Fire")
		else
			if not particles[name] then warn("Particle doesn't exist!: "..name) return end
			thing = Instance.new("ParticleEmitter")
			thing.Texture = particles[name]
		end
		
		for property, val in properties do
			thing[property] = val
		end
		Debris:AddItem(thing, 30)

		return thing
	end,

	-- Returns a PointLight with the specified PROPERTIES (in a dictionary).
	-- Recommended to include:
	-- Brightness (number), Color (Color3), Range (number)
	MakeGlowByProperties = function(properties):PointLight
		local glow = Instance.new("PointLight")
		for property, val in properties do
			thing[property] = val
		end

		Debris:AddItem(glow, 30)
		return glow
	end,
	
	
	MakeFade = function(part:BasePart)
		local fadeOut = TweenService:Create(part, TweenInfo.new(0.4, Enum.EasingStyle.Linear),
			{Transparency = 0.5})
		local fadeIn = TweenService:Create(part, TweenInfo.new(0.4, Enum.EasingStyle.Linear),
			{Transparency = 0})
		fadeOut.Completed:Connect(function()
			if part then fadeIn:Play() end
		end)
		fadeIn.Completed:Connect(function()
			if part then fadeOut:Play() end
		end)
		fadeOut:Play()
	end,
	
	
	-- Makes an explosion at a certain position, then returns it.
	-- Another parameter, "fling", is a number that represents how strong the fling
	-- should be. Leave it unpassed or set to 0 for no fling.
	-- Recommended 1-100 for the fling.
	-- Feel free to change BlastRadius property to make the area of effect bigger.
	MakeExplosion = function(pos:Vector3, fling:number):Explosion
		if not fling then fling=0 end
		local exp = Instance.new("Explosion")
		exp.Position = pos
		exp.DestroyJointRadiusPercent = 0
		exp.BlastRadius = 10
		exp.BlastPressure = 0
		if fling>0 then
			exp.Hit:Connect(function(hit, distance)
				if not hit then return end
				if hit.Parent==AttackParts then return end
				if hit.Parent:IsA("Model") then
					hit = hit.Parent.PrimaryPart
				end
				attackFunctions.Fling(hit, fling)
			end)
		end
		exp.Parent = workspace
		return exp
	end,
	
	
	-- Flings a given BasePart. The strength makes it a further fling.
	-- Recommended to keep the strength 1-100.
	Fling = function(part:BasePart, strength:number)
		if not part then return end
		local flingDirection = (part.CFrame.LookVector + part.CFrame.UpVector*3) * strength/2.5

		local bv = Instance.new("BodyVelocity")
		bv.P = 1750
		bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		bv.Velocity = flingDirection
		
		Debris:AddItem(bv,0.1)
		bv.Parent = part
	end,


	-- Changes the size of a given part to the new size, spam-setting the size to do so.
	-- The delay parameter is how long is taken between each change. (Default 0.08)
	-- (so retro!!!! omg)
	SizeChangeStuttery = function(part:BasePart, size:Vector3, time:number, delay:number)
		if not delay then delay = 0.08 end
		local steps = math.ceil(time/delay)
		local changePerStep = (size-part.Size)/steps
		for i = 1, steps do
			part.Size += changePerStep
			task.wait(delay)
		end
		part.Size = size
	end,

	-- Changes the size of a given part to the new size using a tween.
	-- You can also specify an EasingStyle and EasingDirection. (Default Linear and Out)
	-- (If you want the color to change or something, I recommend doing your own tween.)
	SizeChangeSmooth = function(part:BasePart, size:Vector3, time:number, eass:Enum.EasingStyle, easd:Enum.EasingDirection)
		if not eass then eass = Enum.EasingStyle.Linear end
		if not easd then easd = Enum.EasingDirection.Out end
		local change = TweenService:Create(part, TweenInfo.new(time, eass, easd), {Size=size})
		change:Play()
		change.Completed:Wait()
	end,


	-- Function for a hit effect that flips the target over. Pass in a BasePart or Model.
	Flip = function(hit)
		local char = hit
		if hit:IsA("BasePart") then char = hit.Parent end
		char:PivotTo(char:GetPivot()*CFrame.Angles(math.pi, 0, 0))
	end,

	-- Function for a hit effect that makes squares fly out when the target is hit.
	-- (you can provide a basepart or the character)
	-- By default, they are pure red, 0.5x0.5x0.5 size, no rotation, moderate fling, 3 of them.
	-- (Note that if the rotation is not 0, it will be a random number of degrees from -rotation to +rotation.)
	-- (So, a full range of rotation would be if rotation was set to 180.)
	-- Defaults:
	-- Color is #FF0000 (pure red); Amount is 3; Size is 0.5; Rotation is 0; FlingStrength is 6
	OnHitSquares = function(hit, color:Color3, amount:number, size:number, rotation:number, flingStrength:number)
		if not hit:IsA("Model") then hit = hit.Parent end
		-- Makes squares fly out.
		if not color then color = Color3.new(1,0,0) end
		if not amount then amount = 3 end
		if not size then size = 0.5 end
		if not rotation then rotation = 0.5 end
		if not flingStrength then flingStrength = 6 end
		for i = 1, amount do
			local square = Instance.new("Part")
			square.Material = "SmoothPlastic"
			square.Anchored, square.CanCollide, square.CanQuery, square.CanTouch =
				false, false, false, false
			square.Size = Vector3.new(size, size, size)
			square.Color = color
			square.CFrame = CFrame.new(hit:GetPivot().Position)*CFrame.Angles(
				math.rad(math.random(-rotation, rotation)),
				math.rad(math.random(-rotation, rotation)),
				math.rad(math.random(-rotation, rotation))
			)
			square.Parent = workspace.AttackParts
			-- fling effect
			square:ApplyImpulse(square:GetMass()*
				(CFrame.new(0, flingStrength*7, 0)*
					CFrame.Angles(0, math.random()*2*math.pi, 0)*
					CFrame.new(0, 0, -flingStrength)).Position)
		end
	end,
	
	
	
	
	
	
	
	------------------------------ QOL/AUTOMATIVE FUNCTIONS ------------------------------
	
	-- Returns the PlayingAs stat of a provided player (given their Character, or the Player itself).
	GetUserPlayingAs = function(plr):string
		if plr:IsA("Model") then plr = Players:GetPlayerFromCharacter(plr) end
		if plr then
			return require(script.Parent.Parent.DataStore).GetStat(plr, "PlayingAs")
		else
			print("hi ypu forgot to add this")
			return "dog"
		end
	end,

	-- Returns several stats of a provided player (given their Character, or the Player itself).
	-- To retrieve multiple stats, put them as several parameters.
	-- e.g. GetStat(game.Players.Skit_y, "Money", "Inventory", "PlayingAs")
	GetStat = function(plr, ...)
		if plr:IsA("Model") then plr = Players:GetPlayerFromCharacter(plr) end
		if not plr then return nil end
		local stats = {...}
		local returnedData = {}
		for i, stat in stats do
			table.insert(returnedData, require(script.Parent.Parent.DataStore).GetStat(plr, stat))
		end
		return returnedData
	end,

	-- Sets one stat of a provided player (given their Character, or the Player itself).
	-- To set multiple stats, you must call this function several times.
	SetStat = function(plr, statname, newvalue)
		if plr:IsA("Model") then plr = Players:GetPlayerFromCharacter(plr) end
		if not plr then return nil end
		require(script.Parent.Parent.DataStore).SetStat(plr, statname, newvalue)
	end,

	-- Returns the current mouse aim.
	-- This function is NOT RECOMMENDED unless you REALLY ABSOLUTELY need it.
	-- It takes one RemoteFunction call to execute this if the player has ForwardAimOnly turned on.
	-- (ForwardAimOnly is a stat.)
	GetCurrentMouseAim = function(plr):Vector3
		if plr:IsA("Model") then plr = Players:GetPlayerFromCharacter(plr) end
		if not plr then return nil end
		
		local forwardAimOnly = require(script.Parent.Parent.DataStore).GetStat(plr, "ForwardAimOnly")
		if forwardAimOnly then
			return plr.Character:GetPivot().LookVector -- return the straight-forward vector
		end
		return mouseAimFunc:InvokeClient(plr)[1]
	end,

	-- Returns the current position of the mouse.
	-- This function is NOT RECOMMENDED unless you REALLY ABSOLUTELY need it.
	-- It takes one RemoteFunction call to execute this if the player has ForwardAimOnly turned on.
	-- (ForwardAimOnly is a stat.)
	-- jk i didnt ad the remote event yet
	GetCurrentMousePosition = function(plr):CFrame
		if plr:IsA("Model") then plr = Players:GetPlayerFromCharacter(plr) end
		if not plr then return nil end

		local forwardAimOnly = require(script.Parent.Parent.DataStore).GetStat(plr, "ForwardAimOnly")
		if forwardAimOnly then
			return plr.Character:GetPivot()*CFrame.new(0, -3, -80)
		end
		return CFrame.new(mouseAimFunc:InvokeClient(plr)[2])
	end,
	
	
	
	-- Returns a unit vector that faces straight forward from the specified model.
	ForwardVector = function(model:Model):Vector3
		local lookVector = model:GetPivot().LookVector
		return Vector3.new(lookVector.X, 0, lookVector.Z).Unit
	end,

	-- Welds two provided parts.
	WeldParts = function(part0:BasePart, part1:BasePart):WeldConstraint
		local weld = Instance.new("WeldConstraint")
		weld.Part0, weld.Part1 = part0, part1
		weld.Parent = part1
		return weld
	end,
	
	-- Welds all the children of a model to the provided PrimaryPart.
	-- Also recursively does so on models inside this model.
	WeldModel = function(model:Model, primaryPart:BasePart)
		for i, child in model:GetChildren() do
			if child:IsA("Model") then
				attackFunctions.WeldModel(child, primaryPart)
			elseif child:IsA("BasePart") then
				child.Anchored, child.CanCollide, child.Massless = false, false, true
				attackFunctions.WeldParts(primaryPart, child)
			end
		end
	end,
	
	-- Creates a part of the specified type (partType) and with the specified data (objData).
	-- partType is Ball, Block, Cylinder, Wedge, Mesh, or ServerStoragePart.
	-- objData is a dictionary of properties that we give to the part.
	-- For instance, {Transparency=0.2, Size=Vector3.new(20,20,1)}.
	--
	-- NOTE!: If partType is ServerStoragePart, objData is expected to have an AssetName key,
	-- representing the name of the desired asset in ServerStorage.
	MakePart = function(partType:string, objData, lifetime:number):BasePart
		if not lifetime then lifetime = 20 end
		local part
		if partType == "ServerStoragePart" or partType == "SSP" then
			-- ServerStoragePart, so search for asset
			-- Ensure it exists (assetName and asset both exist)
			local assetName = objData["AssetName"]
			if not assetName then warn("Could not find asset name when using a move") return end
			local asset = AttackModels:FindFirstChild(assetName)
			if not asset then warn("Could not find asset "..assetName.." when using a move") return end
			-- Create the asset
			part = asset:Clone()
			if part:IsA("Model") then
				-- If it's a model, unanchor all children and weld them to the PrimaryPart
				-- Then, we now edit the PrimaryPart
				attackFunctions.WeldModel(part, part.PrimaryPart)
				part = part.PrimaryPart
			end
			
			part.Anchored = false--true
			part.CanCollide = false
			part.Massless = true
		else
			if partType == "Ball" then
				part = Instance.new("Part")
				if objData["Size"] and (objData["Size"].X~=objData["Size"].Y or objData["Size"].X~=objData["Size"].Z) then
					part.Shape = Enum.PartType.Block
					local thing = Instance.new("SpecialMesh")
					thing.MeshType = Enum.MeshType.Sphere
					thing.Parent = part
				else
					part.Shape = Enum.PartType.Ball
				end
			elseif partType == "Block" then
				part = Instance.new("Part")
				part.Shape = Enum.PartType.Block
			elseif partType == "Cylinder" then
				part = Instance.new("Part")
				part.Shape = Enum.PartType.Cylinder
			elseif partType == "Wedge" then
				part = Instance.new("Part")
				part.Shape = Enum.PartType.Wedge
			elseif partType == "Mesh" then
				part = Instance.new("MeshPart")
			end

			part.Anchored = false--true
			part.CanCollide = false
			part.Massless = true
			part.Material = "SmoothPlastic"
		end
		
		-- Loop through objData and assign the properties to the part
		for property, value in pairs(objData) do
			if property=="AssetName" then continue end
			part[property] = value
		end
		Debris:AddItem(part, lifetime)
		-- Return the part now that we're done
		return part
	end,
	
	-- Gives the passed-in parts a velocity with a specified vector, and returns the BodyVelocity objects.
	-- The parts can be a BasePart or an array containing BaseParts.
	ApplyVelocity = function(parts, movementPath:Vector3, dontStackSpeed:boolean)
		if parts:IsA("BasePart") then
			parts = {parts}
		end
		
		-- Activate all the projectiles
		-- (could probably switch this to TweenService)
		local bvs = {}
		for i, proj in parts do
			local bv = proj:FindFirstChild("BodyVelocity")
			if bv and not dontStackSpeed then
				bv.Velocity = bv.Velocity.Unit*(bv.Velocity.Magnitude+movementPath.Magnitude)
			else
				bv = Instance.new("BodyVelocity")
				bv.Velocity = movementPath
				bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
				bv.Parent = proj
			end
			table.insert(bvs, bv)
		end
		
		return bvs
	end,


	-- Changes the Humanoid's speed by the given amount, and returns the new quantity.
	-- If it is a Player or Character, it will get their Humanoid.
	ChangeSpeed = function(humanoid, amount):number
		if humanoid:IsA("Player") then
			humanoid = humanoid.Character.Humanoid
		elseif humanoid:IsA("Model") then
			humanoid = humanoid.Humanoid
		end
		humanoid.WalkSpeed += amount
		return humanoid.WalkSpeed
	end,

	-- Set the Humanoid's speed to the given amount, and returns the difference.
	-- If it is a Player or Character, it will get their Humanoid.
	SetSpeed = function(humanoid, amount):number
		if humanoid:IsA("Player") then
			humanoid = humanoid.Character.Humanoid
		elseif humanoid:IsA("Model") then
			humanoid = humanoid.Humanoid
		end
		local diff = amount-humanoid.WalkSpeed
		humanoid.WalkSpeed += diff
		return diff
	end,



	
	
	-- status

	-- Applies "Fatigue", which is PURELY VISUAL. This just makes some smoke come off them.
	-- It returns the Smoke object. You can simply :Destroy() it when you're done.
	StatusEffectExhaustion = function(character:Model)
		local smoke = Instance.new("Smoke")
		smoke.Color = Color3.new(0.454902, 0.12549, 0.12549)
		smoke.Size = 20
		smoke.Parent = character.PrimaryPart

		return smoke
	end,
	
	-- Applies "Bind", which is PURELY VISUAL. This just makes rings around a player.
	-- It returns the rings that were used. You can simply :Destroy() them when you're done.
	-- (size function tbd, for now it's always the same size)
	StatusEffectBind = function(character:Model, color:Color3)
		local data1 = {
			AssetName = "Ring",
			Color = color,
			Size = Vector3.new(10, 10, 0.3)
		}
		local ring1 = attackFunctions.MakePart("ServerStoragePart", data1, 120)
		local ring2 = attackFunctions.MakePart("ServerStoragePart", data1, 120)
		local ring3 = attackFunctions.MakePart("ServerStoragePart", data1, 120)
		local target = character.PrimaryPart
		local weld1
		
		ring1.CFrame = target.CFrame*CFrame.Angles(math.pi/2, 0, 0)
		weld1 = Instance.new("WeldConstraint")
		weld1.Part0, weld1.Part1 = ring1, target
		weld1.Parent = ring1
		ring1.Parent = workspace.AttackParts

		ring2.CFrame = target.CFrame*CFrame.new(0,3,0)*CFrame.Angles(math.pi/2, 0, 0)
		weld1 = Instance.new("WeldConstraint")
		weld1.Part0, weld1.Part1 = ring2, target
		weld1.Parent = ring2
		ring2.Parent = workspace.AttackParts

		ring3.CFrame = target.CFrame*CFrame.new(0,6,0)*CFrame.Angles(math.pi/2, 0, 0)
		weld1 = Instance.new("WeldConstraint")
		weld1.Part0, weld1.Part1 = ring3, target
		weld1.Parent = ring3
		ring3.Parent = workspace.AttackParts
		
		return {ring1, ring2, ring3}
	end,

	-- Applies "Poison", which damages for x ticks, y damage each, spaced by z seconds.
	StatusEffectPoison = function(character:Model, ticks:number, tickDmg:number, spacedBy:number)
		local intensity = ticks*tickDmg/5
		local particles = attackFunctions.MakeParticlesByIntensity("Skulls", Color3.new(0.34902, 0.027451, 0.458824), intensity)
		local target = character.PrimaryPart
		
		particles.Parent = target
		
		coroutine.wrap(function()
			for i = 1, ticks do
				character.Humanoid:TakeDamage(tickDmg)
				task.wait(spacedBy)
			end
		end)()
	end,

	-- Applies "Stun", which anchors the player and "traps them" in a tiny ball with a specified color.
	-- Based on PBORA paralysis.
	StatusEffectStun = function(character:Model, color:Color3, duration:number)
		if not color then color=Color3.new(1,1,1) end
		if not duration then duration=5 end
		
		local target = character.PrimaryPart
		target.Anchored = true
		
		local data1 = {
			Anchored = true,
			Color=color,
			Transparency=0.5,
			Size = Vector3.new(3, 3, 3)
		}
		local stunPart = attackFunctions.MakePart("Ball", data1, duration)
		stunPart.CFrame = target.CFrame
		stunPart.Parent = workspace.AttackParts
		--stunPart.Destroying:Connect(function() target.Anchored = false end)
		task.delay(duration, function() target.Anchored = false end)

		-- visuals
		--local intensity = 30
		--local particles = attackFunctions.MakeParticlesByIntensity("Sparkles", color, intensity)
		--particles.Parent = stunPart
		
	end,

	-- Applies "Freeze", which anchors the player and "traps them" in an ice cube.
	-- Based on PBORA IceBeam.
	StatusEffectFreeze = function(character:Model, color:Color3, duration:number)
		if not color then color=Color3.new(0,1,1) end
		if not duration then duration=5 end

		local target = character.PrimaryPart
		target.Anchored = true

		local data1 = {
			Anchored = true,
			Color=color,
			Transparency=0.5,
			Size = Vector3.new(3, 6, 3)
		}
		local stunPart = attackFunctions.MakePart("Block", data1, duration)
		stunPart.CFrame = target.CFrame
		stunPart.Parent = workspace.AttackParts
		--stunPart.Destroying:Connect(function() target.Anchored = false end)
		task.delay(duration, function() target.Anchored = false end)

		-- visuals
		--local intensity = 30
		--local particles = attackFunctions.MakeParticlesByIntensity("Sparkles", color, intensity)
		--particles.Parent = stunPart

	end,
	
	
	
	
	
	
	
	-- less useful functions

	-- Continuously randomizes the color of a given Instance.
	-- instance is the instance, colorArray is an array of Color3 objects.
	-- colorMode is either "Sequence" or "Random", and colorWait is how much we wait between.
	ColorLoop = function(instance:Instance, colorArray, colorMode, colorWait)

		-- Sequence of colors
		if colorMode == "Sequence" then

			-- For a ParticleEmitter, make a ColorSequence (so every particle has these colors!)
			if instance:IsA("ParticleEmitter") then
				local theSequence = {}
				for i, color in colorArray do
					table.insert(theSequence, ColorSequenceKeypoint.new(i/#colorArray, color))
				end
				instance.Color = ColorSequence.new(theSequence)
			else
				-- For any other Instance, make the color change via sequence, then loop around
				local i = 1
				while instance do
					instance.Color = colorArray[i]
					i = (i+1) % #colorArray
					task.wait(colorWait)
				end
			end

			-- Random colors
		elseif colorMode == "Random" then

			-- For any Instance, make the color select a random option
			while instance do
				if instance:IsA("ParticleEmitter") then
					instance.Color = ColorSequence.new(colorArray[math.random(1,#colorArray)])
				else
					instance.Color = colorArray[math.random(1,#colorArray)]
				end
				task.wait(colorWait)
			end
		end
	end,
	
	
	
	
	


























































































































	
	-- for your sake please don't use these
	
	------------------------------ ACTUAL MOVE TEMPLATES ------------------------------

	--ServerStorageBarrage = function(user:Model, movementPath:Vector3, dmg:number, onHitFunc, styleData:typeof(defaultServerStorageBarrageStyleData))
	--	if not styleData.Inner then
	--		styleData.Inner = {AttackModels[styleData.AssetName].Color}
	--	end
	--	ReconcileTable(styleData, defaultServerStorageBarrageStyleData) -- fills in defaults
	--	-- fills in InnerSize, OuterSize, Intensity based on the value of the Size field
	--	attackFunctions.FillInSize(styleData, "ServerStorageBarrage")
	--	-- We won't be editing the styleData anymore.

	--	local projDatas = {
	--		{
	--			-- inner
	--			AssetName=styleData.AssetName,
	--			Size=styleData.InnerSize,
	--			Color=styleData.Inner[1]
	--		},
	--	}

	--	-- Drop their speed (save curMon to detect if they evolved or anything stupid like that)
	--	local speedDrop = user.Humanoid.WalkSpeed*(1-styleData.UserSpeedMulti)
	--	local curMon = attackFunctions.UserPlayingAs(user)
	--	user.Humanoid.WalkSpeed -= speedDrop

	--	-- Actual projectile making
	--	for i = 1, styleData.RepeatAmount do
	--		-- Decide if this is forward aim or mouse aim
	--		local path = styleData.ForceCharacterAim and
	--			attackFunctions.ForwardVector(user)*movementPath.Magnitude or movementPath
	--		local projs = attackFunctions.Projectile(user, path, {"ServerStoragePart"}, projDatas)
	--		attackFunctions.RegisterWeaponPart(user, projs, dmg, onHitFunc, styleData.OnTerrainHitFunc, styleData)
	--		if styleData.OnCreateFunc then styleData.OnCreateFunc(projs[1]) end

	--		-- Handling the windup
	--		if styleData.Windup~=0 then
	--			projs[1].Anchored = true
	--			task.delay(styleData.Windup, function() projs[1].Anchored = false end)
	--		end

	--		-- Colors and other visuals
	--		if #styleData.Inner>1 then
	--			task.spawn(function() attackFunctions.ColorLoop(projs[1], styleData.Inner,
	--				styleData.ColorMode, styleData.ColorWait) end)
	--		end
	--		if styleData.DoParticles then
	--			local e = attackFunctions.MakeParticles(styleData.ParticleName, styleData.VisualsColor,
	--				styleData.Intensity)
	--			if styleData.RepeatAmount>1 and e:IsA("ParticleEmitter") then e.Rate /= 3 end
	--			if #styleData.VisualsColor>1 then
	--				task.spawn(function() attackFunctions.ColorLoop(e, styleData.VisualsColor,
	--					styleData.VisualsColorMode, styleData.ColorWait) end)
	--			end
	--			e.Parent = projs[1]
	--		end
	--		if styleData.DoGlow then
	--			local g = attackFunctions.MakeGlow(styleData.VisualsColor, styleData.Intensity)
	--			g.Parent = projs[1]
	--			if #styleData.VisualsColor>1 then
	--				task.spawn(function() attackFunctions.ColorLoop(g, styleData.VisualsColor,
	--					styleData.VisualsColorMode, styleData.ColorWait) end)
	--			end
	--		end
	--		if styleData.DoFade then
	--			attackFunctions.MakeFade(projs[1])
	--		end
	--		task.wait(styleData.Delay)
	--	end

	--	-- Restore their speed if they didn't evolve or anything else stupid during the time
	--	if curMon==attackFunctions.UserPlayingAs(user) then
	--		user.Humanoid.WalkSpeed += speedDrop
	--	end
	--end,
	

	--OneBarrage = function(user:Model, movementPath:Vector3, dmg:number, onHitFunc, styleData:typeof(defaultOneBarrageStyleData))
	--	ReconcileTable(styleData, defaultOneBarrageStyleData) -- fills in defaults
	--	-- fills in InnerSize, OuterSize, Intensity based on the value of the Size field
	--	attackFunctions.FillInSize(styleData, "OneBarrage")
		
	--	-- We won't be editing the styleData anymore.

	--	local projDatas = {
	--		{
	--			-- inner
	--			Transparency = styleData.InnerT,
	--			Size = Vector3.zero,
	--			Color = styleData.Inner[1]
	--		},
	--	}

	--	-- Drop their speed (save curMon to detect if they evolved or anything stupid like that)
	--	local speedDrop = user.Humanoid.WalkSpeed*(1-styleData.UserSpeedMulti)
	--	local curMon = attackFunctions.UserPlayingAs(user)
	--	user.Humanoid.WalkSpeed -= speedDrop

	--	-- Actual projectile making
	--	for i = 1, styleData.RepeatAmount do
	--		-- Decide if this is forward aim or mouse aim
	--		local path = styleData.ForceCharacterAim and
	--			attackFunctions.ForwardVector(user)*movementPath.Magnitude or movementPath
	--		local projs = attackFunctions.Projectile(user, path, {styleData.Shape}, projDatas)
	--		attackFunctions.RegisterWeaponPart(user, projs, dmg, onHitFunc, styleData.OnTerrainHitFunc, styleData)
	--		if styleData.OnCreateFunc then styleData.OnCreateFunc(projs[1]) end

	--		-- Handling the windup
	--		if styleData.Windup~=0 then
	--			projs[1].Anchored = true
	--			local growInner = TweenService:Create(projs[1], TweenInfo.new(styleData.Windup, Enum.EasingStyle.Linear),
	--				{Size=styleData.InnerSize})
	--			growInner.Completed:Connect(function() projs[1].Anchored = false end)
	--			growInner:Play()
	--		else
	--			projs[1].Size = styleData.InnerSize
	--		end

	--		-- Colors and other visuals
	--		if #styleData.Inner>1 then
	--			task.spawn(function() attackFunctions.ColorLoop(projs[1], styleData.Inner,
	--				styleData.ColorMode, styleData.ColorWait) end)
	--		end
	--		if styleData.DoParticles then
	--			local e = attackFunctions.MakeParticles(styleData.ParticleName, styleData.VisualsColor,
	--				styleData.Intensity)
	--			if styleData.RepeatAmount>1 and e:IsA("ParticleEmitter") then e.Rate /= 3 end
	--			if #styleData.VisualsColor>1 then
	--				task.spawn(function() attackFunctions.ColorLoop(e, styleData.VisualsColor,
	--					styleData.VisualsColorMode, styleData.ColorWait) end)
	--			end
	--			e.Parent = projs[1]
	--		end
	--		if styleData.DoGlow then
	--			local g = attackFunctions.MakeGlow(styleData.VisualsColor, styleData.Intensity)
	--			g.Parent = projs[1]
	--			if #styleData.VisualsColor>1 then
	--				task.spawn(function() attackFunctions.ColorLoop(g, styleData.VisualsColor,
	--					styleData.VisualsColorMode, styleData.ColorWait) end)
	--			end
	--		end
	--		if styleData.DoFade then
	--			attackFunctions.MakeFade(projs[1])
	--		end
	--		task.wait(styleData.Delay)
	--	end

	--	-- Restore their speed if they didn't evolve or anything else stupid during the time
	--	if curMon==attackFunctions.UserPlayingAs(user) then
	--		user.Humanoid.WalkSpeed += speedDrop
	--	end
	--end,
	
	
	--TwoBarrage = function(user:Model, movementPath:Vector3, dmg:number, onHitFunc, styleData:typeof(defaultTwoBarrageStyleData))
	--	ReconcileTable(styleData, defaultTwoBarrageStyleData) -- fills in defaults
	--	-- fills in InnerSize, OuterSize, Intensity based on the value of the Size field
	--	attackFunctions.FillInSize(styleData, "TwoBarrage")
		
	--	-- We won't be editing the styleData anymore.
		
	--	local projDatas = {
	--		{
	--			-- inner
	--			Transparency = styleData.InnerT,
	--			Size = Vector3.zero,
	--			Color = styleData.Inner[1]
	--		},
	--		{
	--			-- outer
	--			Transparency = styleData.OuterT,
	--			Size = Vector3.zero,
	--			Color = styleData.Outer[1]
	--		},
	--	}
		
	--	-- Drop their speed (save curMon to detect if they evolved or anything stupid like that)
	--	local speedDrop = user.Humanoid.WalkSpeed*(1-styleData.UserSpeedMulti)
	--	local curMon = attackFunctions.UserPlayingAs(user)
	--	user.Humanoid.WalkSpeed -= speedDrop

	--	-- Actual projectile making
	--	for i = 1, styleData.RepeatAmount do
	--		-- Decide if this is forward aim or mouse aim
	--		local path = styleData.ForceCharacterAim and
	--			attackFunctions.ForwardVector(user)*movementPath.Magnitude or movementPath
	--		local projs = attackFunctions.Projectile(user, path, {styleData.ShapeI, styleData.ShapeO}, projDatas)
	--		attackFunctions.RegisterWeaponPart(user, projs, dmg, onHitFunc, styleData.OnTerrainHitFunc, styleData)
	--		if styleData.OnCreateFunc then styleData.OnCreateFunc(projs[1]) styleData.OnCreateFunc(projs[2]) end
			
	--		-- Handling the windup
	--		if styleData.Windup~=0 then
	--			projs[1].Anchored = true
	--			projs[2].Anchored = true
	--			local growInner = TweenService:Create(projs[1], TweenInfo.new(styleData.Windup, Enum.EasingStyle.Linear),
	--				{Size=styleData.InnerSize})
	--			local growOuter = TweenService:Create(projs[2], TweenInfo.new(styleData.Windup, Enum.EasingStyle.Linear),
	--				{Size=styleData.OuterSize})
	--			growInner.Completed:Connect(function() projs[1].Anchored = false end)
	--			growOuter.Completed:Connect(function() projs[2].Anchored = false end)
	--			growInner:Play()
	--			growOuter:Play()
	--		else
	--			projs[1].Size = styleData.InnerSize
	--			projs[2].Size = styleData.OuterSize
	--		end

	--		-- Colors and other visuals
	--		if #styleData.Inner>1 then
	--			task.spawn(function() attackFunctions.ColorLoop(projs[1], styleData.Inner,
	--				styleData.ColorMode, styleData.ColorWait) end)
	--		end
	--		if #styleData.Outer>1 then
	--			task.spawn(function() attackFunctions.ColorLoop(projs[2], styleData.Outer,
	--				styleData.ColorMode, styleData.ColorWait) end)
	--		end
	--		if styleData.DoParticles then
	--			local e = attackFunctions.MakeParticles(styleData.ParticleName, styleData.VisualsColor,
	--				styleData.Intensity)
	--			if styleData.RepeatAmount>1 and e:IsA("ParticleEmitter") then e.Rate /= 3 end
	--			e.Parent = projs[1]
	--			if #styleData.VisualsColor>1 then
	--				task.spawn(function() attackFunctions.ColorLoop(e, styleData.VisualsColor,
	--					styleData.VisualsColorMode, styleData.ColorWait) end)
	--			end
	--		end
	--		if styleData.DoGlow then
	--			local g = attackFunctions.MakeGlow(styleData.VisualsColor, styleData.Intensity)
	--			g.Parent = projs[1]
	--			if #styleData.VisualsColor>1 then
	--				task.spawn(function() attackFunctions.ColorLoop(g, styleData.VisualsColor,
	--					styleData.VisualsColorMode, styleData.ColorWait) end)
	--			end
	--		end
	--		if styleData.DoFade then
	--			attackFunctions.MakeFade(projs[1])
	--			attackFunctions.MakeFade(projs[2])
	--		end
	--		task.wait(styleData.Delay)
	--	end
		
	--	-- Restore their speed if they didn't evolve or anything else stupid during the time
	--	if curMon==attackFunctions.UserPlayingAs(user) then
	--		user.Humanoid.WalkSpeed += speedDrop
	--	end
	--end,


	--Rush = function(user:Model, movementPath:Vector3, dmg:number, onHitFunc, styleData:typeof(defaultRushStyleData))
	--	ReconcileTable(styleData, defaultRushStyleData) -- fills in defaults
	--	-- fills in InnerSize, OuterSize, Intensity based on the value of the Size field
	--	attackFunctions.FillInSize(styleData, "Rush")
	--	-- We won't be editing the styleData anymore.

	--	local projDatas = {
	--		{
	--			-- inner
	--			Transparency = styleData.InnerT,
	--			Size = styleData.InnerSize,
	--			Color = styleData.Inner[1],
	--			Anchored = true
	--		},
	--	}

	--	-- Drop their speed (save curMon to detect if they evolved or anything stupid like that)
	--	local speedDrop = user.Humanoid.WalkSpeed*1
	--	local curMon = attackFunctions.UserPlayingAs(user)
	--	user.Humanoid.WalkSpeed -= speedDrop
		
	--	-- Rushing part
	--	-- Decide if this is forward aim or mouse aim
	--	local path = styleData.ForceCharacterAim and
	--		attackFunctions.ForwardVector(user)*movementPath.Magnitude or movementPath
	--	local bv = Instance.new("BodyVelocity")
	--	bv.Velocity = path
	--	bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
	--	bv.Parent = user.PrimaryPart

	--	-- Actual projectile making
	--	local repeatAmount = styleData.Duration*styleData.PartsPerSecond
	--	local delayBetween = 1/styleData.PartsPerSecond
	--	for i = 1, repeatAmount do
	--		local rock = attackFunctions.MakePart(styleData.Shape, projDatas[1])
	--		rock.CFrame = user:GetPivot()
	--		attackFunctions.RegisterWeaponPart(user, {rock}, dmg, onHitFunc, styleData.OnTerrainHitFunc, styleData)
	--		if styleData.OnCreateFunc then styleData.OnCreateFunc(rock) end
	--		Debris:AddItem(rock, 1.5)
	--		rock.Parent = AttackParts

	--		-- Colors and other visuals
	--		if #styleData.Inner>1 then
	--			task.spawn(function() attackFunctions.ColorLoop(rock, styleData.Inner,
	--				styleData.ColorMode, styleData.ColorWait) end)
	--		end
	--		if styleData.DoParticles then
	--			local e = attackFunctions.MakeParticles(styleData.ParticleName, styleData.VisualsColor,
	--				styleData.Intensity)
	--			if e:IsA("ParticleEmitter") then e.Rate /= 3 end
	--			if #styleData.VisualsColor>1 then
	--				task.spawn(function() attackFunctions.ColorLoop(e, styleData.VisualsColor,
	--					styleData.VisualsColorMode, styleData.ColorWait) end)
	--			end
	--			e.Parent = rock
	--		end
	--		if styleData.DoGlow then
	--			local g = attackFunctions.MakeGlow(styleData.VisualsColor, styleData.Intensity)
	--			if #styleData.VisualsColor>1 then
	--				task.spawn(function() attackFunctions.ColorLoop(g, styleData.VisualsColor,
	--					styleData.VisualsColorMode, styleData.ColorWait) end)
	--			end
	--			g.Parent = rock
	--		end
	--		if styleData.DoFade then
	--			attackFunctions.MakeFade(rock)
	--		end
	--		task.wait(delayBetween)
	--	end

	--	-- Restore their speed if they didn't evolve or anything else stupid during the time
	--	bv:Destroy()
	--	if curMon==attackFunctions.UserPlayingAs(user) then
	--		user.Humanoid.WalkSpeed += speedDrop
	--	end
	--end,


	--FusionBolt = function(user:Model, movementPath:Vector3, dmg:number, onHitFunc, styleData:typeof(defaultFusionBoltStyleData))
	--	ReconcileTable(styleData, defaultRushStyleData) -- fills in defaults
	--	-- fills in InnerSize, OuterSize, Intensity based on the value of the Size field
	--	attackFunctions.FillInSize(styleData, "FusionBolt")
	--	-- We won't be editing the styleData anymore.

	--	local projDatas = {
	--		{
	--			-- inner
	--			Transparency = styleData.InnerT,
	--			Size = styleData.InnerSize,
	--			Color = styleData.Inner[1],
	--			CanCollide = true
	--		},
	--	}

	--	-- Drop their speed (save curMon to detect if they evolved or anything stupid like that)
	--	local speedDrop = user.Humanoid.WalkSpeed*0
	--	local curMon = attackFunctions.UserPlayingAs(user)
	--	user.Humanoid.WalkSpeed -= speedDrop

	--	-- Rushing part
	--	local rock = attackFunctions.MakePart(styleData.Shape, projDatas[1])
	--	rock.CFrame = user:GetPivot()
	--	attackFunctions.RegisterWeaponPart(user, {rock}, dmg, onHitFunc, styleData.OnTerrainHitFunc, styleData)
	--	if styleData.OnCreateFunc then styleData.OnCreateFunc(rock) end
	--	Debris:AddItem(rock, styleData.Duration+0.4)
		
	--	local bv = Instance.new("BodyVelocity")
	--	bv.Velocity = user:GetPivot().LookVector*movementPath.Magnitude
	--	bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
	--	bv.Parent = user.PrimaryPart

	--	rock.Parent = AttackParts
	--	attackFunctions.WeldParts(user.PrimaryPart, rock)
		
	--	for i = 0.2, styleData.Duration, 0.2 do
	--		bv.Velocity = user:GetPivot().LookVector*movementPath.Magnitude
	--		task.wait(0.2)
	--	end
		

	--	-- Restore their speed if they didn't evolve or anything else stupid during the time
	--	rock:Destroy()
	--	bv:Destroy()
	--	if curMon==attackFunctions.UserPlayingAs(user) then
	--		user.Humanoid.WalkSpeed += speedDrop
	--	end
	--end,


	--EarthPower = function(user:Model, movementPath:Vector3, dmg:number, onHitFunc, styleData:typeof(defaultEarthPowerStyleData))
	--	ReconcileTable(styleData, defaultBlizzardStyleData) -- fills in defaults
	--	-- fills in InnerSize, OuterSize, Intensity based on the value of the Size field
	--	attackFunctions.FillInSize(styleData, "EarthPower")
	--	-- We won't be editing the styleData anymore.

	--	local projDatas = {
	--		{
	--			-- inner
	--			Transparency = styleData.InnerT,
	--			Size = styleData.InnerSize,
	--			Color = styleData.Inner[1]
	--		},
	--	}

	--	-- Drop their speed (save curMon to detect if they evolved or anything stupid like that)
	--	local speedDrop = user.Humanoid.WalkSpeed*(1-styleData.UserSpeedMulti)
	--	local curMon = attackFunctions.UserPlayingAs(user)
	--	user.Humanoid.WalkSpeed -= speedDrop

	--	local g
	--	if styleData.DoGlow then
	--		g = attackFunctions.MakeGlow(styleData.VisualsColor, styleData.Intensity)
	--		if #styleData.VisualsColor>1 then
	--			task.spawn(function() attackFunctions.ColorLoop(g, styleData.VisualsColor,
	--				styleData.VisualsColorMode, styleData.ColorWait) end)
	--		end
	--		g.Parent = user.PrimaryPart
	--	end

	--	-- Actual projectile making
	--	local startAt = user:GetPivot()
	--	for i = 1, styleData.RepeatAmount do
	--		local projs = attackFunctions.Projectile(user, movementPath, {"Ball"}, projDatas)
	--		projs[1].CFrame = user:GetPivot()*CFrame.new(
	--			math.random(styleData.Origin[0][0], styleData.Origin[0][1]),
	--			math.random(styleData.Origin[1][0], styleData.Origin[1][1]),
	--			math.random(styleData.Origin[2][0], styleData.Origin[2][1])
	--		)*
	--			CFrame.Angles(math.random()*2*math.pi, math.random()*2*math.pi, math.random()*2*math.pi)
	--		user:PivotTo(startAt)
	--		attackFunctions.RegisterWeaponPart(user, projs, dmg, onHitFunc, styleData.OnTerrainHitFunc, styleData)
	--		if styleData.OnCreateFunc then styleData.OnCreateFunc(projs[1]) end

	--		-- Colors and other visuals
	--		if #styleData.Inner>1 then
	--			task.spawn(function() attackFunctions.ColorLoop(projs[1], styleData.Inner,
	--				styleData.ColorMode, styleData.ColorWait) end)
	--		end
	--		if styleData.DoParticles then
	--			local e = attackFunctions.MakeParticles(styleData.ParticleName, styleData.VisualsColor,
	--				styleData.Intensity)
	--			if e:IsA("ParticleEmitter") then e.Rate /= 8 end
	--			if #styleData.VisualsColor>1 then
	--				task.spawn(function() attackFunctions.ColorLoop(e, styleData.VisualsColor,
	--					styleData.VisualsColorMode, styleData.ColorWait) end)
	--			end
	--			e.Parent = projs[1]
	--		end
	--		if styleData.DoFade then
	--			attackFunctions.MakeFade(projs[1])
	--		end
	--		task.wait(styleData.Delay)
	--	end
		
	--	if g then g:Destroy() end

	--	-- Restore their speed if they didn't evolve or anything else stupid during the time
	--	if curMon==attackFunctions.UserPlayingAs(user) then
	--		user.Humanoid.WalkSpeed += speedDrop
	--	end
	--end,


	--PAMelee = function(user:Model, movementPath:Vector3, dmg:number, onHitFunc, styleData:typeof(defaultPAMeleeStyleData))
	--	ReconcileTable(styleData, defaultPAMeleeStyleData) -- fills in defaults
	--	-- fills in InnerSize, OuterSize, Intensity based on the value of the Size field
	--	attackFunctions.FillInSize(styleData, "PAMelee")
	--	-- We won't be editing the styleData anymore.

	--	local projDatas = {
	--		{
	--			-- inner
	--			Transparency = styleData.InnerT,
	--			Size = styleData.InnerSize,
	--			Color = styleData.Inner[1]
	--		},
	--		{
	--			-- outer
	--			Transparency = styleData.OuterT,
	--			Size = styleData.OuterSize,
	--			Color = styleData.Outer[1]
	--		},
	--	}

	--	-- Drop their speed (save curMon to detect if they evolved or anything stupid like that)
	--	local speedDrop = user.Humanoid.WalkSpeed*(1-styleData.UserSpeedMulti)
	--	local curMon = attackFunctions.UserPlayingAs(user)
	--	user.Humanoid.WalkSpeed -= speedDrop

	--	-- Actual projectile making
	--	local innerMelee = attackFunctions.MakePart(styleData.ShapeI, projDatas[1])
	--	local outerMelee = attackFunctions.MakePart(styleData.ShapeO, projDatas[2])
	--	innerMelee.CFrame = user:GetPivot()
	--	outerMelee.CFrame = user:GetPivot()
	--	attackFunctions.WeldParts(user.PrimaryPart, innerMelee)
	--	attackFunctions.WeldParts(user.PrimaryPart, outerMelee)
	--	Debris:AddItem(innerMelee, styleData.Duration+1)
	--	Debris:AddItem(outerMelee, styleData.Duration+1)
	--	attackFunctions.RegisterWeaponPart(user, {innerMelee, outerMelee}, dmg, onHitFunc, styleData.OnTerrainHitFunc, styleData)
	--	if styleData.OnCreateFunc then styleData.OnCreateFunc(innerMelee) styleData.OnCreateFunc(outerMelee) end
	--	innerMelee.Parent = AttackParts
	--	outerMelee.Parent = AttackParts

	--	-- Colors and other visuals
	--	if #styleData.Inner>1 then
	--		task.spawn(function() attackFunctions.ColorLoop(innerMelee, styleData.Inner,
	--			styleData.ColorMode, styleData.ColorWait) end)
	--	end
	--	if #styleData.Outer>1 then
	--		task.spawn(function() attackFunctions.ColorLoop(outerMelee, styleData.Outer,
	--			styleData.ColorMode, styleData.ColorWait) end)
	--	end
	--	if styleData.DoParticles then
	--		local e = attackFunctions.MakeParticles(styleData.ParticleName, styleData.VisualsColor,
	--			styleData.Intensity)
	--		if e:IsA("ParticleEmitter") then
	--			e.EmissionDirection = Enum.NormalId.Back
	--			e.SpreadAngle = Vector2.new(0,0)
	--		end
	--		if #styleData.VisualsColor>1 then
	--			task.spawn(function() attackFunctions.ColorLoop(e, styleData.VisualsColor,
	--				styleData.VisualsColorMode, styleData.ColorWait) end)
	--		end
	--		e.Parent = outerMelee
	--	end
	--	if styleData.DoGlow then
	--		local g = attackFunctions.MakeGlow(styleData.VisualsColor, styleData.Intensity)
	--		if #styleData.VisualsColor>1 then
	--			task.spawn(function() attackFunctions.ColorLoop(g, styleData.VisualsColor,
	--				styleData.VisualsColorMode, styleData.ColorWait) end)
	--		end
	--		g.Parent = outerMelee
	--	end
	--	if styleData.DoFade then
	--		attackFunctions.MakeFade(innerMelee)
	--		attackFunctions.MakeFade(outerMelee)
	--	end
	--	task.wait(styleData.Duration)
	--	innerMelee:Destroy()
	--	outerMelee:Destroy()

	--	-- Restore their speed if they didn't evolve or anything else stupid during the time
	--	if curMon==attackFunctions.UserPlayingAs(user) then
	--		user.Humanoid.WalkSpeed += speedDrop
	--	end
	--end,


	--Punch = function(user:Model, movementPath:Vector3, dmg:number, onHitFunc, styleData:typeof(defaultPunchStyleData))
	--	ReconcileTable(styleData, defaultPunchStyleData) -- fills in defaults
	--	-- fills in InnerSize, OuterSize, Intensity based on the value of the Size field
	--	attackFunctions.FillInSize(styleData, "Punch")
	--	if styleData.Shape=="Wedge" then
	--		styleData.InnerSize *= Vector3.new(1, 1, 5)
	--	end
	--	-- We won't be editing the styleData anymore.

	--	local projDatas = {
	--		{
	--			-- inner
	--			Transparency = styleData.InnerT,
	--			Size = styleData.InnerSize,
	--			Color = styleData.Inner[1]
	--		},
	--	}

	--	-- Drop their speed (save curMon to detect if they evolved or anything stupid like that)
	--	local speedDrop = user.Humanoid.WalkSpeed*(1-styleData.UserSpeedMulti)
	--	local curMon = attackFunctions.UserPlayingAs(user)
	--	user.Humanoid.WalkSpeed -= speedDrop


	--	-- Actual projectile making
	--	if not user:FindFirstChild("Torso") then return end
		
	--	local arm = user:FindFirstChild("Right Arm")
	--	local shoulder = user.Torso:FindFirstChild("Right Shoulder")
	--	if not (arm and shoulder) then
	--		arm = user:FindFirstChild("Left Arm")
	--		shoulder = user.Torso:FindFirstChild("Left Shoulder")
	--		if not (arm and shoulder) then
	--			warn(user.Name.." tried to punch without any arms")
	--			return
	--		end
	--	end
	--	local shoulderNaturalPos = shoulder.C0
		
	--	local rock = attackFunctions.MakePart(styleData.Shape, projDatas[1])
	--	if styleData.Shape=="Wedge" then
	--		rock.CFrame = arm.CFrame*CFrame.new(0, -1-rock.Size.Z/2, 0)*CFrame.Angles(-math.pi/2, 0, 0)
	--	else
	--		rock.CFrame = arm.CFrame*CFrame.new(0, -1, 0)
	--	end
	--	attackFunctions.WeldParts(arm, rock)
	--	attackFunctions.RegisterWeaponPart(user, {rock}, dmg, onHitFunc, styleData.OnTerrainHitFunc, styleData)
	--	if styleData.OnCreateFunc then styleData.OnCreateFunc(rock) end
	--	Debris:AddItem(rock, styleData.Duration+1)
	--	rock.Parent = AttackParts

	--	-- Colors and other visuals
	--	if #styleData.Inner>1 then
	--		task.spawn(function() attackFunctions.ColorLoop(rock, styleData.Inner,
	--			styleData.ColorMode, styleData.ColorWait) end)
	--	end
	--	if styleData.DoParticles then
	--		local e = attackFunctions.MakeParticles(styleData.ParticleName, styleData.VisualsColor,
	--			styleData.Intensity)
	--		if #styleData.VisualsColor>1 then
	--			task.spawn(function() attackFunctions.ColorLoop(e, styleData.VisualsColor,
	--				styleData.VisualsColorMode, styleData.ColorWait) end)
	--		end
	--		e.Parent = rock
	--	end
	--	if styleData.DoGlow then
	--		local g = attackFunctions.MakeGlow(styleData.VisualsColor, styleData.Intensity)
	--		if #styleData.VisualsColor>1 then
	--			task.spawn(function() attackFunctions.ColorLoop(g, styleData.VisualsColor,
	--				styleData.VisualsColorMode, styleData.ColorWait) end)
	--		end
	--		g.Parent = rock
	--	end
	--	if styleData.DoFade then
	--		attackFunctions.MakeFade(rock)
	--	end
		
	--	-- i dont care that the left arm will punch right anwyay
	--	for i = 0.1, styleData.Duration, 0.1 do
	--		shoulder.C0 = shoulderNaturalPos*CFrame.new(0, -0.5, 0)*CFrame.Angles(
	--			(math.random())*math.pi/2, -- range from 0 to 90
	--			0,
	--			(math.random()+2)*math.pi/4 -- range from 180 to 270
	--		)
	--		task.wait(0.1)
	--	end
	--	shoulder.C0 = shoulderNaturalPos
	--	rock:Destroy()

	--	-- Restore their speed if they didn't evolve or anything else stupid during the time
	--	if curMon==attackFunctions.UserPlayingAs(user) then
	--		user.Humanoid.WalkSpeed += speedDrop
	--	end
	--end,
	
	
	--Blizzard = function(user:Model, movementPath:Vector3, dmg:number, onHitFunc, styleData:typeof(defaultBlizzardStyleData))
	--	ReconcileTable(styleData, defaultBlizzardStyleData) -- fills in defaults
	--	-- fills in InnerSize, OuterSize, Intensity based on the value of the Size field
	--	attackFunctions.FillInSize(styleData, "Blizzard")
	--	-- We won't be editing the styleData anymore.

	--	local projDatas = {
	--		{
	--			-- inner
	--			Transparency = styleData.InnerT,
	--			Size = styleData.InnerSize,
	--			Color = styleData.Inner[1]
	--		},
	--	}

	--	-- Drop their speed (save curMon to detect if they evolved or anything stupid like that)
	--	local speedDrop = user.Humanoid.WalkSpeed*(1-styleData.UserSpeedMulti)
	--	local curMon = attackFunctions.UserPlayingAs(user)
	--	user.Humanoid.WalkSpeed -= speedDrop

	--	-- Actual projectile making
	--	local startAt = user:GetPivot()
	--	for i = 1, styleData.RepeatAmount do
	--		-- Decide if this is forward aim or mouse aim
	--		local path = styleData.ForceCharacterAim and
	--			attackFunctions.ForwardVector(user)*movementPath.Magnitude or movementPath
	--		local projs = attackFunctions.Projectile(user, path, {"Ball"}, projDatas)
	--		projs[1].CFrame = user:GetPivot()*CFrame.Angles(0, math.random()*2*math.pi, 0)*
	--			CFrame.new(0, 0, -15)
	--		user:PivotTo(startAt)
	--		attackFunctions.RegisterWeaponPart(user, projs, dmg, onHitFunc, styleData.OnTerrainHitFunc, styleData)
	--		if styleData.OnCreateFunc then styleData.OnCreateFunc(projs[1]) end

	--		-- Colors and other visuals
	--		if #styleData.Inner>1 then
	--			task.spawn(function() attackFunctions.ColorLoop(projs[1], styleData.Inner,
	--				styleData.ColorMode, styleData.ColorWait) end)
	--		end
	--		if styleData.DoParticles then
	--			local e = attackFunctions.MakeParticles(styleData.ParticleName, styleData.VisualsColor,
	--				styleData.Intensity)
	--			if e:IsA("ParticleEmitter") then e.Rate /= 3 end
	--			if #styleData.VisualsColor>1 then
	--				task.spawn(function() attackFunctions.ColorLoop(e, styleData.VisualsColor,
	--					styleData.VisualsColorMode, styleData.ColorWait) end)
	--			end
	--			e.Parent = projs[1]
	--		end
	--		if styleData.DoGlow then
	--			local g = attackFunctions.MakeGlow(styleData.VisualsColor, styleData.Intensity)
	--			if #styleData.VisualsColor>1 then
	--				task.spawn(function() attackFunctions.ColorLoop(g, styleData.VisualsColor,
	--					styleData.VisualsColorMode, styleData.ColorWait) end)
	--			end
	--			g.Parent = projs[1]
	--		end
	--		if styleData.DoFade then
	--			attackFunctions.MakeFade(projs[1])
	--		end
	--		task.wait(styleData.Delay)
	--	end

	--	-- Restore their speed if they didn't evolve or anything else stupid during the time
	--	if curMon==attackFunctions.UserPlayingAs(user) then
	--		user.Humanoid.WalkSpeed += speedDrop
	--	end
	--end,
	

	--RockSlide = function(user:Model, movementPath:Vector3, dmg:number, onHitFunc, styleData:typeof(defaultRockSlideStyleData))
	--	ReconcileTable(styleData, defaultRockSlideStyleData) -- fills in defaults
	--	-- fills in InnerSize, OuterSize, Intensity based on the value of the Size field
	--	attackFunctions.FillInSize(styleData, "RockSlide")
	--	-- We won't be editing the styleData anymore.

	--	local projDatas = {
	--		{
	--			-- inner
	--			Transparency = styleData.InnerT,
	--			Size = styleData.InnerSize,
	--			Color = styleData.Inner[1],
	--			Anchored = true,
	--			CanCollide = true
	--		},
	--	}


	--	-- Actual projectile making
	--	for i = 1, styleData.RepeatAmount do
	--		local rock = attackFunctions.MakePart(styleData.Shape, projDatas[1])
	--		rock.CFrame = user:GetPivot()*
	--			CFrame.Angles(0, i/styleData.RepeatAmount*2*math.pi, 0)*
	--			CFrame.new(0, -rock.Size.Y/2, -4-rock.Size.Z/2)
	--		attackFunctions.RegisterWeaponPart(user, {rock}, dmg, onHitFunc, styleData.OnTerrainHitFunc, styleData)
	--		if styleData.OnCreateFunc then styleData.OnCreateFunc(rock) end
	--		Debris:AddItem(rock, 8)
	--		rock.Parent = AttackParts

	--		-- Colors and other visuals
	--		if #styleData.Inner>1 then
	--			task.spawn(function() attackFunctions.ColorLoop(rock, styleData.Inner,
	--				styleData.ColorMode, styleData.ColorWait) end)
	--		end
	--		if styleData.DoParticles then
	--			local e = attackFunctions.MakeParticles(styleData.ParticleName, styleData.VisualsColor,
	--				styleData.Intensity)
	--			if #styleData.VisualsColor>1 then
	--				task.spawn(function() attackFunctions.ColorLoop(e, styleData.VisualsColor,
	--					styleData.VisualsColorMode, styleData.ColorWait) end)
	--			end
	--			e.Parent = rock
	--		end
	--		if styleData.DoGlow then
	--			local g = attackFunctions.MakeGlow(styleData.VisualsColor, styleData.Intensity)
	--			if #styleData.VisualsColor>1 then
	--				task.spawn(function() attackFunctions.ColorLoop(g, styleData.VisualsColor,
	--					styleData.VisualsColorMode, styleData.ColorWait) end)
	--			end
	--			g.Parent = rock
	--		end
	--		if styleData.DoFade then
	--			attackFunctions.MakeFade(rock)
	--		end
	--	end
		
	--end,
}

return attackFunctions
