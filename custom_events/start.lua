function onEvent(name,value1,value2)
	if name == 'start' then 
            setProperty('healthBarBG.alpha', 0.5)
		    setProperty('healthBar.alpha', 0.5)
            setProperty('scoreTxt.alpha', 0.5)
		    setProperty('iconP1.alpha', 0.5)
	    	setProperty('iconP2.alpha', 0.5)
	    	setProperty('timeBar.alpha', 0.5)
	    	setProperty('timeTxt.alpha', 0.5)
	    	setProperty('timeBarBG.alpha', 0.5)
	end
end