
-- The PROFILE_TEMPLATE table is what new profile "Profile.Data" will default to:
local PROFILE_TEMPLATE = {
	PlayerLevel = 0,
	EXP = 0,
	PlaySessions = {}, -- list of dictionaries like {Start=time, End=time} (ie play sessions) (joining and leaving)
	MonLevels = {}, -- dictionary of {Bagon=10, Litwick=60, etc} (ie levels of each mon)
	EarnedUnlockedMons = {}, -- list of {Kyogre, Groudon} (ie mons you obtained by earning them, not from default)
	Inventory = {["Water Stone"]=1}
}
-- Used for temporary data, which is not saved.
local TEMP_DATA = {
	PlayingAs = "", -- mon you are rn
	BaseForm = "", -- base form of the current mon in-use (determines exp gain)
	UnlockedMons = {}, -- every mon you can play as (defaults + earned)
	Moveset = {}, -- stores moves like ["Ember"] = {Slot = 1, LastUsedAt = DateTime.now().UnixTimestampMillis/1000, Uses = 0, Cooldown = 8, Function = func}
	DisableStatUpdates = false, -- prevents spamming stat updates in stuff like morphing
	ForwardAimOnly = false, -- used for aiming forward only (toggleable)

	SpawnArea = "Random", -- string of the name of the spawn area they selected
	CurrentObby = "None", -- string of the name of which obby the player is in
	Checkpoint = "None" -- string of the name of the checkpoint they reached within obby
}

local defaultUnlockedMons = {
	"Bulbasaur", "Charmander", "Squirtle", "Caterpie", "Weedle", "Sandshrew", "Oddish", "Diglett", "Geodude",
	"Gastly", "Onix", "Goldeen", "Magikarp", "Porygon", "Dratini", "Totodile", "Pichu",
	"Pineco", "Slugma", "Swinub", "Remoraid", "Torchic", "Wobbuffet",
	"Taillow", "Nincada", "Aron", "Swablu", "Baltoy", "Bagon", "Beldum",
	"Shieldon", "Pachirisu", "Munchlax", "Riolu", "Gible", "Woobat", "Venipede", "Scraggy",
	"Archen", "Zorua", "Emolga", "Karrablast", "Shelmet", "Joltik", "Klink", "Axew", "Cubchoo",
	"Druddigon", "Pawniard", "Deino", "Larvesta", "Regirock",
	
	"Eevee",
	"Groudon"
	
	--"Mew", "Shiny Mew", "Ancient Mew", "Reshiram", "Shiny Reshiram", "Beta Celebi",
	--"Lugia","Ho-oh","Celebi"
}
-- "Articuno", "Zapdos", "Moltres", "Mew", "Celebi", "Latias", "Latios", "Kyogre", "Groudon", "Rayquaza", "Jirachi"
-- uhh oops turn it into a dictionary
local clone = {}
for i, mon in defaultUnlockedMons do clone[mon]=true end
defaultUnlockedMons = clone


-- note to self: taken from tutorials section of the documentation LOL
-- link: https://madstudioroblox.github.io/ProfileStore/tutorial/

-- basically just add stuff to PROFILE_TEMPLATE so ya
-- btw for dictionaries, if you have NUMBERS AND STRINGS as keys, only numerically indexed data will be stored
-- but ALL STRINGS is ok


-- Required Services --
local ProfileStore = require(script.ProfileStore)
local Players = game:GetService("Players")
local Stylization = require(game.ReplicatedStorage.Stylization)


-- Private variables --

local PlayerStore = ProfileStore.New("PlayerStore", PROFILE_TEMPLATE)
local Profiles: {[player]: typeof(PlayerStore:StartSessionAsync())} = {}
local TempProfiles: {[player]: typeof(TEMP_DATA)} = {}

local updateEvent = game.ReplicatedStorage.ClientDataUpdateEvent
local movesFunc = game.ReplicatedStorage.UsingMoveFunction
local morphFunc = game.ReplicatedStorage.MorphingFunction
local settingsFunc = game.ReplicatedStorage.UpdateSettingsFunction

local charAddedConnections = {} -- array to store CharacterAdded connections

-- Public variables --

local module = {} -- functions to return


-- Private functions --

-- deepCopy function used to deep copy TEMP_DATA for each player and monData for each mon
local function deepCopy(original)
	local copy = {}
	for k, v in pairs(original) do
		if type(v)=="table" then
			v = deepCopy(v)
		end
		copy[k] = v
	end
	return copy
end


-- Private functions

-- Loads the data of a player via ProfileService
local function PlayerAdded(player: Player)
	local profile = PlayerStore:StartSessionAsync(tostring(player.UserId), {
		Cancel = function() return player.Parent ~= Players end,
	})

	if profile then
		profile:AddUserId(player.UserId)
		--table.clear(profile.Data)
		profile:Reconcile() -- Fill in missing variables from PROFILE_TEMPLATE (optional)
		profile.OnSessionEnd:Connect(function()
			Profiles[player] = nil
			TempProfiles[player] = nil
			if charAddedConnections[player] then charAddedConnections[player]:Disconnect() end
			player:Kick("Profile session end - Please rejoin")
		end)

		if player.Parent == Players then
			Profiles[player] = profile
			profile.Data.MonLevels.Oddish = 19
			profile.Data.Inventory = {["Water Stone"] = 1}
			profile.Data.EarnedUnlockedMons.Exeggcute = nil
			-- Not necessary to do the extra "Data" step for TempProfiles, but it makes code look nicer,
			--     since Profiles[player].Data[key] and TempProfiles[player].Data[key] is so sick
			TempProfiles[player] = {Data = deepCopy(TEMP_DATA)}
			print("Profile loaded for "..player.DisplayName.."!")
			DoStuffAfterJoiningGame(player)
		else
			-- The player has left before the profile session started
			profile:EndSession()
		end
	else
		-- This condition should only happen when the Roblox server is shutting down
		player:Kick("Profile load fail - Please rejoin")
	end
end

-- Depending on if operation is "Add" or "Set" or "Reset", adds a list of moves to the moveset
-- (moveArray is an array of strings)
local function UpdateMoveset(player, operation, moveArray)
	local curMoves = module.GetStat(player, "Moveset")
	if operation=="Reset" or operation=="Set" then
		curMoves = {}
	end
	if operation=="Set" or operation=="Add" then
		local MoveMaster = require(script.Parent.MoveMaster)
		for i, newMove in moveArray do
			curMoves[newMove] = {
				Slot = #curMoves+1,
				LastUsedAt = 0,
				Uses = 0,
				Cooldown = MoveMaster.Cooldowns[newMove],
				Function = MoveMaster.Scripts[newMove]
			}
		end
	end
	module.SetStat(player, "Moveset", curMoves)
end

-- When a player spawns in, load according to this function
function DoStuffAfterJoiningGame(player: Player)
	-- i am gonna choose to edit the profiles directly
	-- (normally i would use getstat and setstat)
	local profile = module.GetProfile(player)
	local tempProfile = module.GetTempProfile(player)
	
	-- play session initializing (for keeping track of playtime)
	table.insert(profile.Data["PlaySessions"], {Start=os.clock()})
	
	-- initialize unlocked mons
	tempProfile.Data["UnlockedMons"] = deepCopy(defaultUnlockedMons)
	for i, mon in profile.Data["EarnedUnlockedMons"] do
		tempProfile.Data["UnlockedMons"][mon] = true
	end
	tempProfile.Data["UnlockedMons"][true] = nil --i have no idea how this happened
	
	-- controls exp gain
	coroutine.wrap(function()
		local plrName = player.Name
		while Players:FindFirstChild(plrName) do
			profile.Data.EXP+=10000
			local baseForm = tempProfile.Data.BaseForm
			if baseForm~="" then
				if profile.Data.EXP > profile.Data.MonLevels[baseForm]/3 then
					profile.Data.EXP = 0
					profile.Data.MonLevels[baseForm] += 1
					-- using setstat here so that it signals to the client to update its version of the stats
					module.SetStat(player, "PlayerLevel", profile.Data.PlayerLevel+1)
				end
			end
			task.wait(1)
		end
	end)()
	
	-- clears some temp stats when they spawn
	player.CharacterAdded:Connect(function()
		--tempProfile.Data.PlayingAs = ""
		module.SetStat(player, "DisableStatUpdates", true)
		module.SetStat(player, "BaseForm", "")
		module.SetStat(player, "PlayingAs", "")
		UpdateMoveset(player, "Reset")
		-- Unlocked mons check
		local unlocked = module.GetStat(player, "UnlockedMons")
		local monLevels = module.GetStat(player, "MonLevels")
		for mon, monReqs in Stylization.UnlockReqs do
			if unlocked[mon] or not monReqs or type(monReqs)~="table" then continue end
			local allMet = true
			for reqMon, level in monReqs do
				if not monLevels[reqMon] or monLevels[reqMon] < level then
					allMet = false
					break
				end
			end
			-- AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA DELETE THIS
			allMet = true
			if allMet then
				module.GetStat(player, "EarnedUnlockedMons")[mon] = true
				unlocked[mon] = true
			end
		end
		unlocked[true] = nil -- idk how that happened lol
		module.SetStat(player, "DisableStatUpdates", false)
		print(module.GetStat(player, "SpawnArea").." "..module.GetStat(player, "CurrentObby").." "..module.GetStat(player, "Checkpoint"))
		require(script.Parent.SpawnpointHandler).SpawnPlayer(player)
	end)
end


-- Public functions --

-- Returns the profile of the player (permanent data ONLY)
function module.GetProfile(player: Player)
	if Profiles[player] then
		return Profiles[player]
	else
		warn("Called GetProfile on a Player without a profile: "..player.Name)
		return
	end
end

-- Returns the tempProfile of the player (temporary data for just this session)
function module.GetTempProfile(player: Player)
	if TempProfiles[player] then
		return TempProfiles[player]
	else
		warn("Called GetTempProfile on a Player without a profile: "..player.Name)
		return
	end
end

-- Returns a specific key from either profile or tempProfile
function module.GetStat(player: Player, key: string)
	local profile = module.GetProfile(player)
	if profile.Data[key]~=nil then
		return profile.Data[key]
	else
		profile = module.GetTempProfile(player)
		if profile.Data[key]~=nil then
			return profile.Data[key]
		else
			warn("Called GetStat and key wasn't found: "..player.Name..", key="..key)
			return
		end
	end
end

-- Updates a specific key to have a new value
function module.SetStat(player: Player, key: string, newValue: any)
	local profile = module.GetProfile(player)
	local tempProfile = module.GetTempProfile(player)
	if profile.Data[key]~=nil then
		profile.Data[key] = newValue
	else
		if tempProfile.Data[key]~=nil then
			tempProfile.Data[key] = newValue
		else
			warn("Called SetStat and key wasn't found: "..player.Name..", key="..tostring(key)..", val="..tostring(newValue))
		end
	end
	if not tempProfile.Data.DisableStatUpdates and key~="EXP" then
		updateEvent:FireClient(player, profile.Data, tempProfile.Data)
	end
end



-- Code --

-- In case Players have joined the server earlier than this script ran:
for _, player in Players:GetPlayers() do
	task.spawn(PlayerAdded, player)
end

Players.PlayerAdded:Connect(PlayerAdded)

Players.PlayerRemoving:Connect(function(player)
	local profile = Profiles[player]
	if profile ~= nil then
		profile.Data["PlaySessions"][#(profile.Data["PlaySessions"])]["End"] = os.clock()
		profile:EndSession()
	end
end)

updateEvent.OnServerEvent:Connect(function(plr)
	if not Profiles[plr] then repeat task.wait(0.1) until Profiles[plr] end
	if plr.Name=="AlpacaLord200" or plr.DisplayName=="IHateHideousMass" then
		local thing = module.GetProfile(plr).Data
		print("profile")
		for i, guy in thing do
			print(i,guy)
			if typeof(i)=="Instance" then print("AAAAAAAAAAAAA",i) end
			if typeof(guy)=="table" then
				print("a")
				for j, m in guy do
					if typeof(j)=="Instance" then print("AAAAAAAAAAAAA",j) end
					if typeof(m)=="Instance" then print("AAAAAAAAAAAAA",m) end
				end
				print("b")
			end
		end
		print()
		local thing = module.GetTempProfile(plr).Data
		print("temp profile")
		for i, guy in thing do
			print(i,guy)
			if typeof(i)=="Instance" then print("AAAAAAAAAAAAA",i) end
			if typeof(guy)=="table" then
				print("a")
				for j, m in guy do
					if typeof(j)=="Instance" then print("AAAAAAAAAAAAA",j) end
					if typeof(m)=="Instance" then print("AAAAAAAAAAAAA",m) end
				end
				print("b")
			end
		end
		print()
	end
	updateEvent:FireClient(plr, module.GetProfile(plr).Data, module.GetTempProfile(plr).Data)
end)

movesFunc.OnServerInvoke = function(plr, moveName, mouseAim:Vector3, characterAim:Vector3, usedAtTick, hitscanResult)
	-- Load the move info; we will be trying to use this move
	local moveset = module.GetStat(plr, "Moveset")
	local moveInfo = moveset[moveName]
	
	-- If they don't have the move on the server (somehow), hang for a little bit and try again
	if not moveInfo then
		task.wait(0.5)
		if not moveInfo then warn(plr.Name.." cheated? "..moveName) return end -- move not there
		moveInfo = moveset[moveName]
	end
	
	-- Check if they can use the move
	if plr.Character.Humanoid.Health == 0 then return end
	local cdLeft = moveInfo.Cooldown - (DateTime.now().UnixTimestampMillis/1000 - moveInfo.LastUsedAt)
	if cdLeft >= 0.1 then return end -- 0.1 leniency (the client has the accurate cooldown anyway)
	
	-- They can use it, now make final adjustments
	mouseAim = mouseAim.Unit
	characterAim = characterAim.Unit
	
	-- Call its function
	task.spawn(function() moveInfo.Function(plr, plr.Character, mouseAim, moveInfo.Uses, usedAtTick, hitscanResult) end)
	
	-- And return
	moveInfo.Uses += 1
	moveInfo.LastUsedAt = DateTime.now().UnixTimestampMillis/1000
	
	return true
end

morphFunc.OnServerInvoke = function(plr, morphInto, isEvolution)
	-- validity check
	if plr.Character.Humanoid.Health == 0 then return end
	
	if isEvolution then
		-- if you can actually evolve into it (for mons that are evos)
		local playingAs = module.GetStat(plr, "PlayingAs")
		local evoData = Stylization.Evolutions[playingAs]
		if not evoData then return end
		
		-- sequential search through the list of mons the user can evolve into
		local thisEvo = nil
		for i, evo in evoData do if evo.To==morphInto then thisEvo = evo break end end
		if not thisEvo then return end
		
		-- determine if you have the reqs
		local baseForm = module.GetStat(plr, "BaseForm")
		if thisEvo.Need=="Level" then
			if module.GetStat(plr, "MonLevels")[baseForm] < thisEvo.Quantity then return end
		else
			--if not module.GetStat(plr, "Inventory")[thisEvo.Need] or
				--module.GetStat(plr, "Inventory")[thisEvo.Need] < thisEvo.Quantity then return end
		end
		-- good job you passed
	else
		-- if you have it (for mons that aren't evos)
		if not module.GetStat(plr, "UnlockedMons")[morphInto] then return end
		-- good job you passed
	end
	
	-- now morph into it
	module.SetStat(plr, "DisableStatUpdates", true) -- disable stat updates during this period
	module.SetStat(plr, "PlayingAs", morphInto)
	if not isEvolution then
		-- if not an evolution then mark it as base form (and set lvl to 1 also)
		module.SetStat(plr, "BaseForm", morphInto)
		if not module.GetStat(plr, "MonLevels")[morphInto] then
			module.GetStat(plr, "MonLevels")[morphInto] = 1
			module.SetStat(plr, "PlayerLevel", module.GetStat(plr, "PlayerLevel")+1)
		end
		--plr.Character:PivotTo(CFrame.new(-909.317, 24.782, 418.01)) -- temporary
	end
	local monStats = require(script.Parent.MorphSpawning).Morph(plr, morphInto, isEvolution)
	print(monStats)
	UpdateMoveset(plr, "Set", monStats.Moves)
	--if not isEvolution then  plr.Character:PivotTo(CFrame.new(-201.698, 304.381, 1286.933)) end -- temporary
	--if not isEvolution then  plr.Character:PivotTo(CFrame.new(13520.764, -70.754, 929.67)) end -- temporary
	if not isEvolution then require(script.Parent.SpawnpointHandler).SpawnPlayer(plr) end
	
	module.SetStat(plr, "DisableStatUpdates", false) -- re-enable them at the end
	return true
end

settingsFunc.OnServerInvoke = function(plr, statName, newValue)
	-- check if this is a permitted stat to change
	if not (statName=="ForwardAimOnly" or
		statName=="SpawnArea" or
		statName=="CurrentObby" or
		statName=="Checkpoint"
		) then return end
	if statName=="Checkpoint" or (statName=="CurrentObby" and newValue~="None") then
		if not (plr.Name=="SkarlitRibbons" or plr.Name=="AlpacaLord200") then return end
	end
	if statName=="CurrentObby" and newValue=="None" and module.GetStat(plr, "CurrentObby")=="None" then return end
	
	module.SetStat(plr, statName, newValue)
	
	if statName=="CurrentObby" or statName=="Checkpoint" then
		plr:LoadCharacterAsync() -- respawn the player to reflect change
	end
	return true
end


return module
