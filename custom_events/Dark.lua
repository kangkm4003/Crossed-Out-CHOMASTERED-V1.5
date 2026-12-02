function onEvent(name,value1,value2)
	if name == 'Dark' then 
        if value1 == 'do' then
            doTweenAlpha('camHUDOff', 'camHUD', 0, 0.01, 'linear')
            doTweenAlpha('camGameOff', 'camGame', 0, 0.01, 'linear') 
            setProperty('CUpheqdshid.alpha', 0)
        end

        if value1 == 'not' then
            doTweenAlpha('camHUDOff', 'camHUD', 1, 0.01, 'linear')
            doTweenAlpha('camGameOff', 'camGame', 1, 0.01, 'linear') 
            cameraFlash(camOther, 'FFFFFF', '1');
            setProperty('serious.alpha', 0)
            setProperty('CUpheqdshid.alpha', 1)
            removeLuaSprite('Dark')
            
            setProperty('health', 1)
            setProperty('healthBar.alpha', 1)
	        setProperty('iconP1.alpha', 1)
	        setProperty('iconP2.alpha', 1)
	    	setProperty('timeBar.alpha', 0)
	    	setProperty('timeTxt.alpha', 0)
	    	setProperty('timeBarBG.alpha', 0)
        end
	end
end