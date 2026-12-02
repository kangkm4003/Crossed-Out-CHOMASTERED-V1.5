function onEndSong()
	if songName == 'crossed-out' then
		setPropertyFromClass('flixel.FlxG','save.data.clear', true)
	end
end