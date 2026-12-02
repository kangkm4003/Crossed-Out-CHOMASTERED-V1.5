function onCreate()
	makeAnimatedLuaSprite('Nightmare Sans Stage','stage/sans/Nightmare Sans Stage', -1300, -100)
	addAnimationByPrefix('Nightmare Sans Stage','Normal','Normal instance',24, true)
	addAnimationByPrefix('Nightmare Sans Stage','dd','dd instance',24, true)
	setScrollFactor('Nightmare Sans Stage', 1, 1);
	scaleObject('Nightmare Sans Stage', 1.2, 1.2);

	addLuaSprite('Nightmare Sans Stage', false);
	objectPlayAnimation('Nightmare Sans Stage','Normal',false)

	makeAnimatedLuaSprite('sans_jumpscare','effect/NightmareJumpscares02', -200, -650)
	addAnimationByPrefix('sans_jumpscare','SansScare','Wussup Bitch instance',24, false)
	setObjectCamera('sans_jumpscare', 'other');

	makeAnimatedLuaSprite('ben_jumpscare','effect/NightmareJumpscares03', -200, -850)
	addAnimationByPrefix('ben_jumpscare','Emmi','Emmi instance',24, false)
	setObjectCamera('ben_jumpscare', 'other');

	makeAnimatedLuaSprite('NMB','characters/nightmare/NMB', -1500, -2500)
	addAnimationByPrefix('NMB','Intro','Intro instance',24, false)
	addAnimationByPrefix('NMB','bye bitch','bye bitch instance',24, false)
	scaleObject('NMB', 2, 2)

	makeAnimatedLuaSprite('static','effect/static', 0, 0)
	addAnimationByPrefix('static','static','static',24, true)
	scaleObject('static', 1.5, 1.5);
	screenCenter('static', 'xy')
	setObjectCamera('static', 'other');

	makeLuaSprite('screendark', 'effect/Dark', 0, 0)
	setScrollFactor('screendark', 0, 0)
	scaleObject('screendark', 1.3, 1.3)
	screenCenter('screendark', 'xy')

	makeLuaText('clear', 'Please clear Crossed Out first :)', 0, 330, 350);
	setObjectCamera('clear', 'other')
	setTextAlignment('clear', 'center')
	setTextSize('clear', 30)
	setObjectCamera('clear', 'other');
end

function onStartCountdown() -- you must clear crossed-out to play this song (or just remove this but dont)
	if not getPropertyFromClass('flixel.FlxG','save.data.clear') then
		addLuaSprite('screendark', true)
		setProperty('camHUD.visible', false)
		runTimer('wait_clear', 1)
		return Function_Stop
	end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
	cameraShake('game', 0.005, 0.2)
	cameraShake('hud', 0.005, 0.2)
	cameraShake('other', 0.005, 0.2)
end

canpress = true

function onUpdate()
	if keyboardJustPressed('SEVEN') then
		if songName == 'final-time' and canpress == true then
			canpress = false
			going_chart_edit = true
			soundFadeOut(null, 1, 0)
			triggerEvent('Camera Follow Pos', '-550', '600')
			doTweenZoom('screenZoom', 'camGame', 1.3, 1.5, 'expoIn')
			setProperty("defaultCamZoom", 1.5) 
			doTweenAlpha('camera_hud_gone', 'camHUD', 0, 0.001)
			endSong();
		end
    end
	if keyboardJustPressed('EIGHT') then
		if songName == 'final-time' and canpress == true then
			canpress = false
			going_chara_edit = true
			soundFadeOut(null, 1, 0)
			cameraSetTarget('dad')
			doTweenAlpha('camera_hud_gone', 'camHUD', 0, 0.001)
			endSong();
		end
	end
	if getProperty('NMB.animation.curAnim.finished') then
		if getProperty('NMB.animation.curAnim.name') == 'Intro' then
			setProperty('NMB.x', -2000)
			setProperty('NMB.y', -250)
			objectPlayAnimation('NMB', 'bye bitch', false)
			runTimer('ben_jumpscare', 1)
		end
	end
end

function onGameOver( ... )
	setProperty('camGame.alpha', 0)
	if going_chara_edit or going_chart_edit then
		return Function_Stop
	end
end

function onSongStart()
	if going_chart_edit or going_chara_edit then
		setSoundVolume(null, 0)
	end
end

function onEndSong()
	if going_chart_edit then
		runTimer('nm_sans_gone', 1.5)
		return Function_Stop;
	end
	if going_chara_edit then
		addLuaSprite('NMB', false)
		objectPlayAnimation('NMB', 'Intro', false)
		playSound('bendy/nmbendy_land', 1)
		return Function_Stop;
	end
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'wait_clear' then
		addLuaSprite('sans_jumpscare', false);
		playSound('sans/scare_sans', 1)
		playSound('Lights_Turn_On', 1)
		cameraShake('game', 0.01, 1)
		cameraShake('hud', 0.01, 1)
		cameraShake('other', 0.01, 1)
		runTimer('static_clear', 0.85)
		runTimer('endSong_clear', 5)
	end
	if tag == 'static' then
		addLuaSprite('static', false);
		doTweenAlpha('camera_fade_out1', 'camHUD', 0, 0.001)
		doTweenAlpha('camera_fade_out2', 'camGame', 0, 0.001)
		doTweenAlpha('static_fade_out', 'static', 0, 1)
		removeLuaSprite('sans_jumpscare', true)
		removeLuaSprite('ben_jumpscare', true)
	end
	if tag == 'static_clear' then
		addLuaSprite('static', false);
		doTweenAlpha('camera_fade_out1', 'camHUD', 0, 0.001)
		doTweenAlpha('camera_fade_out2', 'camGame', 0, 0.001)
		doTweenAlpha('static_fade_out', 'static', 0, 1)
		removeLuaSprite('sans_jumpscare', true)
		removeLuaSprite('Grainshit', true)
		removeLuaSprite('CUpheqdshid', true)
		removeLuaSprite('dark', true)
		addLuaText('clear')
	end
	if tag == 'endSong' then
		if going_chart_edit then
			playMusic('sans/fuck you', 1, true)
		end
		if going_chara_edit then
			playMusic('bendy/fuck you', 1, true)
		end
	end
	if tag == 'endSong_clear' then
		endSong()
	end
	if tag == 'ben_jumpscare' then
		removeLuaSprite('NMB', true)
		addLuaSprite('ben_jumpscare', true)
		playSound('Lights_Turn_On', 1)
		playSound('bendy/scare_bendy', 1)
		cameraShake('game', 0.01, 1)
		cameraShake('hud', 0.01, 1)
		cameraShake('other', 0.01, 1)
		runTimer('static', 0.75)
		runTimer('endSong', 2.4)
	end
	if tag == 'nm_sans_gone' then
		setProperty('dad.alpha', 0)
		addLuaSprite('sans_jumpscare', false);
		playSound('sans/scare_sans', 1)
		playSound('Lights_Turn_On', 1)
		cameraShake('game', 0.01, 1)
		cameraShake('hud', 0.01, 1)
		cameraShake('other', 0.01, 1)
		runTimer('static', 0.85)
		runTimer('endSong', 2.5)
	end
end