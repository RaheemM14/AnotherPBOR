
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")

local Zone = require(script.Zone)
local MusicMaster = require(script.Parent.MusicMaster)

local zones = {}
local chunks = {}
local atmospheres = {}
for i, zone in workspace:WaitForChild("Zones"):GetChildren() do
	zones[zone.Name] = zone
end
for i, chunk in ReplicatedStorage:WaitForChild("ZoneThings"):WaitForChild("Chunks"):GetChildren() do
	chunks[chunk.Name] = chunk
end
for i, atmo in ReplicatedStorage:WaitForChild("ZoneThings"):WaitForChild("Atmospheres"):GetChildren() do
	atmospheres[atmo.Name] = atmo
end



if Lighting:FindFirstChildOfClass("Atmosphere") then warn("An Atmosphere exists in Lighting, when Default should be the only one") end
local atmosphere = atmospheres.Default:Clone()
atmosphere.Name = "Atmosphere"
atmosphere.Parent = Lighting

local curZone = "Default"


--local chunkLastLoadedAt = {} -- thing to prevent race condition
--for i, chunk in ReplicatedStorage:WaitForChild("ZoneThings"):WaitForChild("Chunks"):GetChildren() do
--	chunkLastLoadedAt[chunk.Name] = 0
--end



-- Default data for each zone
local default = {
	Music = {}, -- If you want no music, it should be {"Silence"}; blank {} uses the current music
	MusicSelect = "Default",
	LoadChunks = {},
	UnloadChunks = {},
	Atmosphere = "",
	TransitionTime = 1,
	Delay = 0,
	CustomEnterFunction = function() end,
	CustomLeaveFunction = function() end
}
-- use this lit of properties for tweening
local atmosphereProperties = {"Density", "Offset", "Color", "Decay", "Glare", "Haze"}





-- Areas (see below for more info)
local zoneData = {
	Default = default,
	
	--greenzone = {
	--	Music = {},
	--	MusicSelect = "Default",
	--	LoadChunks = {"Aggron", "Altaria"},
	--	UnloadChunks = {"Ancient Mew", "Accelgor"},
	--	Atmosphere = "ZumboSauce",
	--	TransitionTime = 1
	--},
	--redzone = {
	--	Music = {"Chomp", "Jarona", "slots"},
	--	MusicSelect = "Sequence",
	--	LoadChunks = {"Accelgor"},
	--	UnloadChunks = {"Aggron", "Altaria"},
	--	Atmosphere = "ScaryBlue",
	--	TransitionTime = 1
	--},
	--bluezone = {
	--	Music = {"odin", "Jarona", "siren", "suspense", "teleport", "jungle"},
	--	MusicSelect = "Random",
	--	LoadChunks = {"Ancient Mew"},
	--	UnloadChunks = {"Aggron", "Accelgor"},
	--	Atmosphere = "Red",
	--	TransitionTime = 5
	--},
	Regirock = {
		Music = {"Dark Cave HGSS", "Dark Wasteland EOS", "Great Canyon RT", "Mt Bristle EOS",
			"Mt Horn EOS", "Mt Pyre Exterior RSE", "Oreburgh Mine DPP", "Sealed Ruin Pit EOS",
			"The Escape RT", "Sealed Chamber RSE", "Route 111 RSE", "Battle Pyramid RSE",
			"Cave of Origin RSE", "Sealed Ruin EOS"},
		MusicSelect = "Random",
		--LoadChunks = {"Ancient Mew"},
		--UnloadChunks = {"Aggron", "Accelgor"},
		Atmosphere = "Regirock",
		TransitionTime = 0
	},
	ReshiramStart = {
		LoadChunks = {"ReshiramObby"},
		Delay = 8
	}
}

-- can collapse this and the default
--[[
TEMPLATE:
ZoneNameGoesHere = {
    Music = {}, -- array of music names to play (from script.Music) (default uses the current music)
    MusicSelect = "Random", -- either "Random" or "Sequence" (default uses whatever is the current one)
    LoadChunks = {}, -- array of names of chunks to load, or "ALL" to load all (default none)
    UnloadChunks = {}, -- array of names of chunks to unload, or "ALL" to unload all minus the ones in my LoadChunks (default none)
    Atmosphere = "AtmosphereNameHere", -- name of the atmosphere to use (from ReplicatedStorage.ZoneThings.Atmospheres) (default no change)
    TransitionTime = 5, -- time to transition between atmospheres (default 1)
    Delay = 0, -- time before the procedures for this zone start running (used for obbies) (default 0)
    
    -- Or, if you want something else, define this function.
    -- It will run as well.
    -- Upon leaving an area, it will pause, and run the leaving function.
    CustomEnterFunction = function() end,
    CustomLeaveFunction = function() end,
}

EXAMPLE:
["EpicAreaName"] = {
    Music = {"PalletTown"},
    MusicSelect = "Sequence",
    LoadChunks = {"UltraForest"},
    UnloadChunks = {"WhiteCastle"},
    Atmosphere = "",
    TransitionTime = 1,
}
]]




------ CODE ITSELF ------

-- Reconcile zones to have default values if they are empty
for zoneName, thisZoneData in zoneData do
	for property, value in default do
		if thisZoneData[property]==nil then thisZoneData[property]=value end
	end
end





-- Link all zones to activate when you step into them
-- (also has special handling to deactivate zones that get removed,
--  and activate zones that get added; it was just in the tutorial
--  I copied to make part of this, i dont recommend adding new zones
--  during runtime)

local function createZone(zone)
	local thisZoneData:typeof(default) = zoneData[zone.Name]

	local customZone = Zone.new(zone)
	customZone:bindToGroup("EnterOnlyOneZoneAtATime")


	-- When you enter this zone, the settings for it load in
	customZone.localPlayerEntered:Connect(function()
		print(zone.Name)
		task.wait(thisZoneData["Delay"])

		-- Atmosphere transition
		if thisZoneData.Atmosphere~="" then
			local newAtmosphere = atmospheres[thisZoneData.Atmosphere]
			local newProperties = {}
			for i, propertyName in atmosphereProperties do
				newProperties[propertyName] = newAtmosphere[propertyName]
			end
			TweenService:Create(atmosphere,
				TweenInfo.new(thisZoneData.TransitionTime, Enum.EasingStyle.Linear),
				newProperties):Play()
		end
		-- Load in new chunks
		if thisZoneData.LoadChunks~="ALL" then
			for i, chunkName in thisZoneData.LoadChunks do
				--print("before", chunkName, chunks[chunkName], chunks[chunkName].Parent)
				chunks[chunkName].Parent = workspace
				--chunkLastLoadedAt[chunkName] = tick()
				--print("after", chunkName, chunks[chunkName], chunks[chunkName].Parent)
			end
		else
			for chunkName, chunk in chunks do
				chunk.Parent = workspace
				--chunkLastLoadedAt[chunkName] = tick()
			end
		end
		--print("after loading: ",chunkLastLoadedAt,"tick is",tick(),"i am",zone.Name)
		-- Update music
		if zoneData[curZone].MusicSelect~=thisZoneData.MusicSelect and thisZoneData.MusicSelect~="Default" then
			MusicMaster.UpdateSelectionMode(thisZoneData.MusicSelect)
		end
		if zoneData[curZone].Music~=thisZoneData.Music and thisZoneData.Music~={} then
			--print("a")
			MusicMaster.UpdatePlaylist(thisZoneData.Music)
			--print("b")
		end
		-- Call a custom loading function, if there is one
		zoneData[curZone].CustomLeaveFunction()
		thisZoneData.CustomEnterFunction()

		-- Wait for transition to finish
		task.wait(thisZoneData.TransitionTime)

		-- Unload old chunks (except those that were just loaded)
		if thisZoneData.UnloadChunks~="ALL" then
			for i, chunkName in thisZoneData.UnloadChunks do
				if thisZoneData.LoadChunks=="ALL" or thisZoneData.LoadChunks[chunkName] then-- or (tick()-chunkLastLoadedAt[chunkName])<thisZoneData.TransitionTime+0.5
					continue
				end
				chunks[chunkName].Parent = nil
			end
		else
			for chunkName, chunk in chunks do
				if thisZoneData.LoadChunks=="ALL" or thisZoneData.LoadChunks[chunkName] then -- or (tick()-chunkLastLoadedAt[chunkName])<thisZoneData.TransitionTime+0.5
					continue
				end
				chunk.Parent = nil
			end
		end
		--print("after unloading: ",chunkLastLoadedAt,"tick is",tick(),"i am",zone.Name)
		
	end)


	-- This is when you delete an existing zone (not recommended)
	local zoneParentChangeConn
	local function destroyZone()
		customZone:unbindFromGroup("EnterOnlyOneZoneAtATime")
		customZone:destroy()

		zoneParentChangeConn:Disconnect()
		zoneParentChangeConn = nil
	end

	zoneParentChangeConn = zone.AncestryChanged:Connect(function()
		if zone.Parent ~= workspace.Zones then destroyZone() end
	end)
	zone.Destroying:Connect(destroyZone)
end


-- Creating zones
for i, container in zones do
	createZone(container)
end
workspace.Zones.ChildAdded:Connect(createZone)

return nil