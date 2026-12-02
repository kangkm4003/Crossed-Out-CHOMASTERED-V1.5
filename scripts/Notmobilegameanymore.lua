function onCreate()
	makeAnimatedLuaSprite('attack button','effect/Notmobilegameanymore', 50, 250)
	addAnimationByPrefix('attack button','Attack','Attack instance 1',24, true)
	addAnimationByPrefix('attack button','Attack Click','Attack Click instance 1',24, false)
	addAnimationByPrefix('attack button','Attack Cool Down','AttackNA instance 1',24, false)
	setObjectCamera('attack button', 'hud')
	setProperty('attack button.alpha', 0.7)
	scaleObject('attack button', 0.5, 0.5)

	makeAnimatedLuaSprite('dodge button','effect/Notmobilegameanymore', 50, 325)
	addAnimationByPrefix('dodge button','Dodge','Dodge instance 1',24, true)
	addAnimationByPrefix('dodge button','Dodge Click','Dodge click instance 1',24, false)
	setObjectCamera('dodge button', 'hud')
	setProperty('dodge button.alpha', 0.7)
	scaleObject('dodge button', 0.5, 0.5)

	if songName == 'devils-gambit' then
		addLuaSprite('attack button', true)
		objectPlayAnimation('attack button','Attack', false)
		addLuaSprite('dodge button', true)
	end
	if songName == 'final-time' then
		addLuaSprite('dodge button', true)
	end
end

function onEvent(name, value1, value2)
	if name == 'Dark' then
		if value1 == 'not' then
			addLuaSprite('attack button', true)
			objectPlayAnimation('attack button','Attack', false)
		end
	end

	if name == 'StageChange' then
		if value1 == 'Cup2' then
			addLuaSprite('dodge button', true)
			objectPlayAnimation('dodge button','Dodge', false)
		end
		if value1 == 'San1' then
			removeLuaSprite('attack button', false)
			removeLuaSprite('dodge button', false)
		end
		if value1 == 'San2' then
			addLuaSprite('dodge button', true)
		end
		if value1 == 'San4' then
			addLuaSprite('attack button', true)
		end
		if value1 == 'Guitar' then
			removeLuaSprite('attack button', false)
			removeLuaSprite('dodge button', false)
		end
		if value1 == 'FINAL_Run' then
			addLuaSprite('attack button', true)
			addLuaSprite('dodge button', true)
		end
	end
	if name == 'buttom' then
		if value1 == 'Add' then
			addLuaSprite(value2, true)
		end
		if value1 == 'Remove' then
			removeLuaSprite(value2, false)
		end
	end
end

function onUpdate()
	if getProperty('attack button.animation.curAnim.name') == 'Attack Click' then
		setProperty('attack button.x', 57)
		setProperty('attack button.y', 256)
		if getProperty('attack button.animation.curAnim.finished') then
			setProperty('attack button.x', 50)
			setProperty('attack button.y', 250)
			objectPlayAnimation('attack button','Attack', false)
		end
	end

	if getProperty('dodge button.animation.curAnim.name') == 'Dodge Click' then
		setProperty('dodge button.x', 57)
		setProperty('dodge button.y', 331)
		if getProperty('dodge button.animation.curAnim.finished') then
			setProperty('dodge button.x', 50)
			setProperty('dodge button.y', 325)
			objectPlayAnimation('dodge button','Dodge', false)
		end
	end
end
