
-- Variables setup

-- List of all musics by name
local musics = {}
for i, music in game:GetService("ReplicatedStorage"):WaitForChild("ZoneThings"):WaitForChild("Music"):GetChildren() do
	musics[music.Name] = music
end

-- Music object that will always play the current desired track
local musicPlayer = Instance.new("Sound") -- default blank
musicPlayer.Looped = false
musicPlayer.Parent = workspace

-- Playlist variables
local playlist = {}
local selectionMode = "Sequence" -- either Sequence or Random
local currentSong = ""
local currentSongIndex = -1
local currentlyFadingOut = false

-- List of properties to change when switching the sound
local properties = {"SoundId", "PlaybackSpeed", "TimePosition", "Volume"}



-- Module of music functions
local module = {}

-- Smoothly tweens out music over the specified tween time (usually 5)
-- After tweening out, it will :Stop() the music, firing the Stopped event.
-- Thus, a way to track this function's progress is to do musicPlayer.Stopped:Wait().
module.TweenOutMusic = function(tweenTime:number)
	repeat task.wait(0.05) until currentlyFadingOut==false
	currentlyFadingOut = true
	local fadeOut = game.TweenService:Create(musicPlayer,
		TweenInfo.new(tweenTime, Enum.EasingStyle.Linear),
		{Volume = 0}
	)
	fadeOut:Play()
	fadeOut.Completed:Connect(function()
		currentlyFadingOut = false
		musicPlayer:Play() -- this play and wait 1 frame thing is a bandaid fix
		task.wait()
		musicPlayer:Stop()
	end)
end

-- Sets the song to the specified one, and :Play()s it.
-- If songName is nil or "", it is Default (no music).
-- If smoothFadeOutTime is greater than 0, a fade out will be applied.
-- (Not recommended to call this function directly; mostly for internal use.)
module.PlaySong = function(songName:string, smoothFadeOutTime:number)
	if not songName or songName=="" then songName="Silence" end
	if not smoothFadeOutTime then smoothFadeOutTime=0 end
	local newSong = musics[songName]

	--print("anthrax")
	repeat task.wait(0.05) until currentlyFadingOut==false -- busy bee
	--print("rainer")
	
	if musicPlayer.Playing then
		if smoothFadeOutTime==0 then
			musicPlayer:Stop()
			task.wait(0.2) -- so its not instant
		else
			module.TweenOutMusic(smoothFadeOutTime)
			musicPlayer.Stopped:Wait()
		end
	end
	--print("charcolt")
	
	for i, property in properties do
		musicPlayer[property] = newSong[property]
	end
	if songName~="Silence" then
		musicPlayer:Play()
	end
	--print("sapusaur")
end

-- Selects the next song in the playlist, fading the last one out over 5 seconds.
-- If the playlist is empty, it will play the Default track.
-- If selectionMode is "Sequence", it will play the next track (wrapping around).
-- If selectionMode is "Random", it will play a random track (but not this one).
-- You should use this command if you want a new track to play.
module.SelectNewSong = function()
	if #playlist~=0 then
		if selectionMode=="Sequence" then
			if playlist[currentSongIndex]~=currentSong then
				currentSongIndex = 1
			else
				currentSongIndex = (currentSongIndex % #playlist) + 1
			end
			currentSong = playlist[currentSongIndex]
		elseif selectionMode=="Random" then
			local newIndex = math.random(1,#playlist)
			while #playlist>1 and playlist[newIndex]==currentSong do
				newIndex = math.random(1,#playlist)
			end
			currentSongIndex = newIndex
			currentSong = playlist[currentSongIndex]
		else
			musicPlayer.SoundId = ""
			warn(selectionMode.." is not a valid sound selection mode")
		end
		--print("flareth")
		module.PlaySong(currentSong, 5)
	else
		module.PlaySong("Silence", 5)
	end
end

-- Sets the selection mode to a new one. (Ensure it's "Sequence" or "Random"!)
module.UpdateSelectionMode = function(newMode:string)
	selectionMode = newMode
end

-- Updates the playlist, and selects a new song from it.
-- You can also specify a new selection mode, optionally.
module.UpdatePlaylist = function(newPlaylist:typeof(playlist), newMode:string)
	playlist = newPlaylist
	if newMode then module.UpdateSelectionMode(newMode) end
	module.SelectNewSong()
end


-- When a song ends, the next song in the playlist will begin.
-- (If currently fading out, this song is supposed to end arbitrarily to
--  play a new track; thus, a new track will not be played by this automative
--  function in that case.)
musicPlayer.Ended:Connect(function()
	if not currentlyFadingOut then
		module.SelectNewSong()
	end
end)


return module

