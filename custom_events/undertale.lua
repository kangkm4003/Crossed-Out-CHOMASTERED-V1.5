function onEvent(name, value1, value2)
	if name == 'undertale' then
	    if value1 == '!' then
            addLuaSprite('!', true);
			setProperty('!.alpha', 1)
		end

		if value1 == 'Dark' and value2 == 'do' then
        	setProperty('dad.alpha', 0)
			setProperty('boyfriend.alpha', 0)
			setProperty('hall.alpha', 0)
			setProperty('!.alpha', 0)
		end

		if value1 == 'Dark' and value2 == 'not' then
		    setProperty('dad.alpha', 1)
			setProperty('boyfriend.alpha', 1)
			setProperty('hall.alpha', 1)
		end

		if value1 == 'Dark Sound' and value2 == 'do' then
		    playSound('sans/UTsound', 2)
        	setProperty('dad.alpha', 0)
			setProperty('boyfriend.alpha', 0)
			setProperty('hall.alpha', 0)
			setProperty('!.alpha', 0)
			setProperty('battle.alpha', 0)
		end

		if value1 == 'Dark Sound' and value2 == 'not' then
		    playSound('sans/UTsound', 2)
		    setProperty('dad.alpha', 1)
			setProperty('boyfriend.alpha', 1)
			setProperty('hall.alpha', 1)
			setProperty('battle.alpha', 1)
		end
	end
end