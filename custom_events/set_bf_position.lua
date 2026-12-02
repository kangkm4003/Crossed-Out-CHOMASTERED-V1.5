function onEvent(name, value1, value2)
	if name == 'set_bf_position' then
		setProperty('boyfriend.x', value1)
		setProperty('boyfriend.y', value2)
	end
end