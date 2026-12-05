
--[[
Documentation:

When spawning, you will spawn in a random location from the defaultSpawns array.
This is where you "actually spawn".

If the player is not in an obby:
- The menu will load normally, and they will be able to choose an area spawn.

If the player IS in an obby:
- Upon entering the obby, they will appear at the checkpoint labeled Start, and a timer will begin. The obby
	ends when they touch the checkpoint named Reward.
- Their checkpoint will be set to the most recent checkpoint they've touched, and they'll respawn there from
	that point on.
- However, Reward does not actually count as a checkpoint, so they won't spawn there. (It's just here for being
	easier to work with.)
- It will spawn them at the obby's respective checkpoint via teleporting them there really fast.
- They can exit the obby by clicking a button. Their furthest progress will be remembered in the save data.
- ok main takeaway is Start and Reward are special words for obbies


blehh bad documentation
]]


local DataStore = require(script.Parent.DataStore)

local defaultSpawns = game.Workspace.lobby.MenuSpawn:GetChildren()
-- this is an array not a dictionary cuz its easier this way

local areaNameToMapSpawn = {}
local mapSpawnsArray = {}
for i, mapSpawn in workspace.MapSpawns:GetChildren() do
	if mapSpawn:IsA("BasePart") then
		areaNameToMapSpawn[mapSpawn.Name] = mapSpawn
		table.insert(mapSpawnsArray, mapSpawn.Name)
	end
end

-- in this dictionary, Start must be specified for each obby
-- also, Reward is simply the hitbox of the reward, so it won't be treated
--    as a spawn point (it's just here to help with timer sync)
local resh = game.ReplicatedStorage.ZoneThings.Chunks.ReshiramObby
local rock = workspace.RegirockObby
local kart = workspace.KartanaObby
local obbyCheckpoints = {
	Reshiram = {
		Start = resh.Start,
		Point1 = resh.Point1,
		Point2 = resh.Point2,
		Point3 = resh.Point3,
		Point4 = resh.Point4,
		End = resh.End,
		Reward = resh.Reward,
		ShinyPoint = resh.ShinyPoint,
		ShinyReward = resh.ShinyReward,
	},
	Regirock = {
		Start = rock.Start,
		Point1 = rock.Point1,
		Point2 = rock.Point2,
		Point3 = rock.Point3,
		Point4 = rock.Point4,
		Point5 = rock.Point5,
		End = rock.End,
		Reward = rock.Reward,
		ShinyPoint = rock.ShinyPoint,
		ShinyReward = rock.ShinyReward
	},
	Kartana = {
		Start = kart.Start,
		Point1 = kart.Point1,
		Point2 = kart.Point2,
		Point3 = kart.Point3,
		Point4 = kart.Point4,
		End = kart.End,
		Reward = kart.Reward,
		ShinyPoint = kart.ShinyPoint,
		ShinyReward = kart.ShinyReward
	},
}


-- set up touched events for the obbies
for obby, spawnpoints in obbyCheckpoints do
	for spawnName, spawnInstance in spawnpoints do
		
		spawnInstance.Parent = workspace.ServerSideObbyParts
		
		spawnInstance.Touched:Connect(function(hit)
			local plr = game.Players:GetPlayerFromCharacter(hit.Parent)
			if plr then

				-- if it's "Start", begin the obby upon touching it
				-- if it's not, and you are in this obby, then it becomes
				--    your new checkpoint
				-- if it's "Reward", and you are in this obby, you won
				if spawnName=="Start" then
					if DataStore.GetStat(plr, "CurrentObby")~=obby then
						print("you entered obby "..obby..", your checkpoint is Start")
						DataStore.SetStat(plr, "CurrentObby", obby)
						DataStore.SetStat(plr, "Checkpoint", "Start")
						-- also respawn the player
						plr:LoadCharacterAsync()
						--plr.CharacterAppearanceLoaded:Wait()
					end
					
				else
					local plrCurrentObby = DataStore.GetStat(plr, "CurrentObby")
					if plrCurrentObby==obby then
						-- in the obby
						if spawnName=="Reward" then
							
							game.ReplicatedStorage.MessagesEvent:FireClient(plr, "ObbyUnlock", plrCurrentObby)
						
						elseif spawnName=="ShinyReward" then

							game.ReplicatedStorage.MessagesEvent:FireClient(plr, "ObbyUnlock", plrCurrentObby)
						
						else
							print("you progressed in obby "..obby..", your checkpoint is "..spawnName)
							DataStore.SetStat(plr, "Checkpoint", spawnName)
						end
					end
					
				end
			end
		end)
		
	end
end
			



local module = {}

-- "Spawns" the player ON TOP OF the specified part.
-- Note that this simply teleports them there.
module.SpawnAtThisPart = function(plr, part)
	plr.Character:PivotTo(part.CFrame*CFrame.new(0, part.Size.Y+3, 0))
end

-- Spawns the player at a map location.
-- If they have their SpawnArea stat set to "None", it's random.
-- (Spawning is done via SpawnAtThisPart in the same module.)
module.SpawnAtSomeArea = function(plr)
	local chosenArea = DataStore.GetStat(plr, "SpawnArea")
	if chosenArea=="None" or chosenArea=="Random" then
		chosenArea = mapSpawnsArray[math.random(1,#mapSpawnsArray)]
	end
	-- prevent faulty spawn locations
	while areaNameToMapSpawn[chosenArea]==nil do
		warn("Spawn part is nil for area "..chosenArea..", while spawning "..plr.Name)
		chosenArea = mapSpawnsArray[math.random(1,#mapSpawnsArray)]
	end
	module.SpawnAtThisPart(plr, areaNameToMapSpawn[chosenArea])
end

-- Spawns the player at an obby's checkpoint, specified by parameters.
-- Not recommended to call this. To spawn the player, please use
-- the SpawnPlayer function in the same module.
module.SpawnAtSomeObby = function(plr, obby, checkpoint)
	DataStore.SetStat(plr, "CurrentObby", obby)
	if not checkpoint or checkpoint=="None" then
		DataStore.SetStat(plr, "Checkpoint", "Start")
		checkpoint = "Start"
	end
	-- prevent faulty spawn locations
	if obbyCheckpoints[obby][checkpoint]==nil then
		warn("Checkpoint is nil for obby "..obby..", checkpoint "..
			checkpoint..", while spawning "..plr.Name)
	else
		module.SpawnAtThisPart(plr, obbyCheckpoints[obby][checkpoint])
	end
end

-- General function for spawning the player.
-- Either spawns them on the map in some area, or in some obby.
module.SpawnPlayer = function(plr)
	local obby = DataStore.GetStat(plr, "CurrentObby")
	if obby=="None" then
		if DataStore.GetStat(plr, "PlayingAs")~="" and plr.Character.Humanoid.Health>0 then
			module.SpawnAtSomeArea(plr)
		else
			-- spawn at a default spawn
		end
	else
		local checkpoint = DataStore.GetStat(plr, "Checkpoint")
		module.SpawnAtSomeObby(plr, obby, checkpoint)
	end
end

module.Checkpoints = obbyCheckpoints

return module

