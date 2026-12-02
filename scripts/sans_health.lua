function onCreate()
	if songName == 'final-time' then
		makeAnimatedLuaSprite('nm_sans_icon', 'icons/UISansIcon_assets', 80, -60)
		addAnimationByPrefix('nm_sans_icon', 'normal', 'normal', 24, true)
		addAnimationByPrefix('nm_sans_icon', 'loss', 'loss', 24, true)
		addAnimationByPrefix('nm_sans_icon', 'win', 'win', 24, true)
		setObjectCamera('nm_sans_icon', 'hud')

		makeAnimatedLuaSprite('icon_bf', 'icons/icon_bf', 970, 7)
		addAnimationByPrefix('icon_bf', 'normal', 'normal', 24, true)
		addAnimationByPrefix('icon_bf', 'loss', 'loss', 24, true)
		setObjectCamera('icon_bf', 'hud')
		setProperty('icon_bf.flipX', true)
		setObjectOrder('nm_sans_icon', 26)
		addLuaSprite('icon_bf', true)
		objectPlayAnimation('icon_bf', 'normal', false)

		makeLuaSprite('sanshealthbar', 'healthbar/sanshealthbar', 300 , 75)
		setObjectCamera('sanshealthbar', 'hud')
		addLuaSprite('sanshealthbar', true)

		makeLuaSprite('healthRed', '', 360, 73)
		makeGraphic('healthRed', 560, 30, 'FF0000')
		setObjectCamera('healthRed', 'hud')
		addLuaSprite('healthRed', true)

		makeLuaSprite('healthYellow', '', 360, 73)
		makeGraphic('healthYellow', 280, 30, 'FFFF00')
		setObjectCamera('healthYellow', 'hud')
		addLuaSprite('healthYellow', true)
	end
end

function onCreatePost()
	if songName == 'final-time' then
		setProperty('healthBar.alpha', 0)
		setProperty('iconP1.alpha', 0)
		setProperty('iconP2.alpha', 0)

		addLuaSprite('sanshealthbar', true)
		setObjectOrder('sanshealthbar', 25)

		addLuaSprite('healthRed', true)
		setObjectOrder('healthRed', 26)

		addLuaSprite('healthYellow', true)
		setObjectOrder('healthYellow', 28)

		addLuaSprite('nm_sans_icon', false)
		objectPlayAnimation('nm_sans_icon', 'normal', false)
		setObjectOrder('nm_sans_icon', 29)

		setObjectOrder('icon_bf', 30)
		addLuaSprite('icon_bf', true)
		objectPlayAnimation('icon_bf', 'normal', false)
	end
end

function onBeatHit()
	if songName == 'final-time' then
		scaleObject('icon_bf', 1.2, 1.2)
		doTweenX('icon_bf_beat_x', 'icon_bf.scale', 1, 0.3, 'quartOut')
		doTweenY('icon_bf_beat_y', 'icon_bf.scale', 1, 0.3, 'quartOut')

		scaleObject('nm_sans_icon', 1.2, 1.2)
		doTweenX('nm_sans_icon_beat_x', 'nm_sans_icon.scale', 1, 0.3, 'quartOut')
		doTweenY('nm_sans_iconf_beat_y', 'nm_sans_icon.scale', 1, 0.3, 'quartOut')
		if getProperty('health') > 1.6 then
			setProperty('nm_sans_icon.offset.x', -101)
			setProperty('nm_sans_icon.offset.y', -48)
		elseif getProperty('health') < 0.4 then
			setProperty('nm_sans_icon.offset.x', 48)
			setProperty('nm_sans_icon.offset.y', 46)
			setProperty('icon_bf.offset.x', -10)
			setProperty('icon_bf.offset.y', 1)
		else
			setProperty('nm_sans_icon.offset.x', 0)
			setProperty('nm_sans_icon.offset.y', 0)
			setProperty('icon_bf.offset.x', 0)
			setProperty('icon_bf.offset.y', 0)
		end
	end
end

function onUpdate()
	if getProperty('health') > 1.6 then
		objectPlayAnimation('nm_sans_icon', 'loss', false)
		setProperty('nm_sans_icon.offset.x', -101)
		setProperty('nm_sans_icon.offset.y', -48)
	elseif getProperty('health') < 0.4 then
		objectPlayAnimation('nm_sans_icon', 'win', false)
		setProperty('nm_sans_icon.offset.x', 48)
		setProperty('nm_sans_icon.offset.y', -16)
		objectPlayAnimation('icon_bf', 'loss', false)
		setProperty('icon_bf.offset.x', -10)
		setProperty('icon_bf.offset.y', 1)
	else
		objectPlayAnimation('nm_sans_icon', 'normal', false)
		objectPlayAnimation('icon_bf', 'normal', false)
		setProperty('nm_sans_icon.offset.x', 0)
		setProperty('nm_sans_icon.offset.y', 0)
		setProperty('icon_bf.offset.x', 0)
		setProperty('icon_bf.offset.y', 0)
	end

	if songName == 'final-time' then
		if getProperty('health') >= 2 then
			scaleObject('healthYellow', 2, 1)
		else
			scaleObject('healthYellow', getProperty('health'), 1)
		end
	end
end
