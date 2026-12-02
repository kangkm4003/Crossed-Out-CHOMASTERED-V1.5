function onEvent(name,value1,value2)
	if name == 'test' then 
	    makeAnimatedLuaSprite('gay','effect/cuphead/gay', 700, 0)
	    addAnimationByPrefix('gay','YTJT instance','YTJT instance',24, false)
    	setObjectCamera('gay', 'camHUD');
		addLuaSprite('gay', true);
	end
end