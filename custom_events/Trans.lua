function onEvent(name, value1, value2)
	if name == 'Trans' then
	    if value1 == 'do' then
	        addLuaSprite('Trans', true);
	      	setProperty('Trans.alpha', 1)
	    	objectPlayAnimation('Trans','beb instance', false)
		end

		if value1 == 'not' then
	      	setProperty('Trans.alpha', 0)
		end
	end
end