function onEvent(name, value1, value2)
	if name == 'set_opponent_position' then
	    setProperty('dad.x', value1)
		setProperty('dad.y', value2)
	end
end