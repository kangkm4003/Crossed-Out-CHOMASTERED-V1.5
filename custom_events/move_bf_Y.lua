function onEvent(name, value1, value2)
	if name == 'move_bf_Y' then
	    doTweenY('posY', 'boyfriend', value1, value2, 'QuartOut');
	end
end