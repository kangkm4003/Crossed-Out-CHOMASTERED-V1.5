canpause = true

function onEvent(name, value1, value2, strumTime)
	if name == 'disable pause' then
		canpause = false
	end
end

function onPause()
	if canpause == false then
		return Function_Stop
	end
end