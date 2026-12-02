function onCreatePost()
	if songName ~= 'final-time' then
		setTextFont('scoreTxt', 'memphis.otf')
		setProperty('healthBar.scale.y', 2)
		setObjectOrder('healthBar', 22)
		setObjectOrder('cuphealthbar', 23)
		setObjectOrder('bendyhealthbar', 24)
		setObjectOrder('iconP1', 25)
		setObjectOrder('iconP2', 26)
		setObjectOrder('scoreTxt', 27)
	end
	if songName == 'final-time' then
		setProperty('healthBar.scale.y', 1)
		setTextFont('scoreTxt', 'Comic Sans MS.ttf')
	end
end

function onCreate()
	if downscroll then
		makeLuaSprite('cuphealthbar', 'healthbar/cuphealthbar', 320, 63)
		setObjectCamera('cuphealthbar', 'hud')
		setProperty('cuphealthbar.alpha', 0)

		makeLuaSprite('bendyhealthbar', 'healthbar/bendyhealthbar', 290, -3)
		setObjectCamera('bendyhealthbar', 'hud')
		setProperty('bendyhealthbar.alpha', 0)
	end

	if not downscroll then
		makeLuaSprite('cuphealthbar', 'healthbar/cuphealthbar', 320, 625)
		setObjectCamera('cuphealthbar', 'hud')
		setProperty('cuphealthbar.alpha', 0)

		makeLuaSprite('bendyhealthbar', 'healthbar/bendyhealthbar', 290, 559)
		setObjectCamera('bendyhealthbar', 'hud')
		setProperty('bendyhealthbar.alpha', 0)
	end
end

function onEvent(name, value1, value2)
	if name == 'StageChange' then
        if value1 == 'San1' then
			setTextFont('scoreTxt', 'Comic Sans MS.ttf')
			setProperty('healthBar.scale.y', 1)
		end

		if value1 == 'San1' then
			removeLuaSprite('cuphealthbar', true)
		end

		if value1 == 'Guitar2' then
			setTextFont('scoreTxt', 'vcr.ttf')
		end

		if value1 == 'Ben1' then
			setTextFont('scoreTxt', 'DK Black Bamboo.ttf')
		end

		if value1 == 'Ben1.5' then
			setProperty('bendyhealthbar.alpha', 1)
			setProperty('healthBar.scale.y', 2)
		end

		if value1 == 'FINAL_Cup' then
			setTextFont('scoreTxt', 'Bronx.otf')
			setProperty('healthBar.scale.y', 1)
			removeLuaSprite('bendyhealthbar', true)
		end
	end

	if name == 'Dark' then
        if value1 == 'not' then
			setProperty('cuphealthbar.alpha', 1)
		end
	end
end