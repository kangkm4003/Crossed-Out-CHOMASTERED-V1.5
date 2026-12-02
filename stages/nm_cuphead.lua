function onCreate()
	makeLuaSprite('nm_cup_bg', 'stage/cuphead/nightmarecupbg', -2100, -1100)
	scaleObject('nm_cup_bg', 2.2, 2.2)

	makeAnimatedLuaSprite('glow_thingy', 'stage/cuphead/NMClight', -1300, 30)
	addAnimationByPrefix('glow_thingy', 'rgrrr', 'rgrrr instance', 24, true)

	makeAnimatedLuaSprite('CUpheqdshid','stage/cuphead/CUpheqdshid', -350, -200)
	addAnimationByPrefix('CUpheqdshid','Cupheadshit_gif instance ','Cupheadshit_gif instance',24, true)
	setScrollFactor('CUpheqdshid', 0, 0);
	scaleObject('CUpheqdshid', 1.5, 1.5);
	setObjectCamera('CUpheqdshid', 'other');

	makeAnimatedLuaSprite('Grainshit','stage/cuphead/Grainshit', -350, -200)
	addAnimationByPrefix('Grainshit','Geain instance','Geain instance',24, true)
	setScrollFactor('Grainshit', 0, 0);
	scaleObject('Grainshit', 1.5, 1.5);
	setObjectCamera('Grainshit', 'hud');

	makeAnimatedLuaSprite('cup_jumpscare','effect/NightmareJumpscares01', -800, -750)
	addAnimationByPrefix('cup_jumpscare','CupScare','CupScare instance',24, false)
	setObjectCamera('cup_jumpscare', 'other');

	makeAnimatedLuaSprite('static','effect/static', 0, 0)
	addAnimationByPrefix('static','static','static',24, true)
	scaleObject('static', 1.5, 1.5);
	screenCenter('static', 'xy')
	setObjectCamera('static', 'other');

	if downscroll then
		makeLuaSprite('cuphealthbar', 'healthbar/cuphealthbar', 320, 63)
		setObjectCamera('cuphealthbar', 'hud')
	end
	if not downscroll then
		makeLuaSprite('cuphealthbar', 'healthbar/cuphealthbar', 320, 625)
		setObjectCamera('cuphealthbar', 'hud')
	end

	addLuaSprite('nm_cup_bg', false);
	addLuaSprite('glow_thingy', false)
	addLuaSprite('cuphealthbar', true);
	addLuaSprite('CUpheqdshid', true);
	addLuaSprite('Grainshit', true);

	makeLuaSprite('dark', 'effect/Dark', 0, 0)
	setScrollFactor('dark', 0, 0)
	scaleObject('dark', 1.3, 1.3)
	setBlendMode('dark', 'overlay') -- this does not work for some reason (they said it's Haxe problem)
	addLuaSprite('dark', true)
	screenCenter('dark', 'xy')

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
		removeLuaSprite('Grainshit', true)
		removeLuaSprite('CUpheqdshid', true)
		removeLuaSprite('dark', true)
		addLuaSprite('screendark', true)
		setProperty('camHUD.visible', false)
		runTimer('wait_clear', 1)
		return Function_Stop
	end
end

time = 0
canpress = true

function onUpdate(elapsed)
    time = time + elapsed
    setProperty('dark.alpha', (math.sin(time)*0.25)+0.25)
	if keyboardJustPressed('SEVEN') or keyboardJustPressed('EIGHT') then
		if songName == 'devils-gambit' and canpress == true then
			canpress = false
			soundFadeOut(null, 1, 0)
			going_chart_edit = true
			endSong();
		end
    end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
	cameraShake('game', 0.005, 0.2)
	cameraShake('hud', 0.005, 0.2)
	cameraShake('other', 0.005, 0.2)
end

function onGameOver( ... )
	setProperty('camGame.alpha', 0)
	going_chart_edit = false
end
function onSongStart()
	if going_chart_edit then
		setSoundVolume(null, 0)
	end
end
function onEndSong()
	if going_chart_edit then
		doTweenY('nm_cup_gone', 'dad', 1400, 1, 'QuartIn')
		return Function_Stop;
	end
end
function onTweenCompleted(tag)
	if tag == 'nm_cup_gone' then
		addLuaSprite('cup_jumpscare', false);
		playSound('cuphead/scare_cuphead', 1)
		playSound('Lights_Turn_On', 1)
		cameraShake('game', 0.01, 1)
		cameraShake('hud', 0.01, 1)
		cameraShake('other', 0.01, 1)
		runTimer('static', 0.85)
		runTimer('endSong', 2.5)
	end
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'wait_clear' then
		addLuaSprite('cup_jumpscare', false);
		playSound('cuphead/scare_cuphead', 1)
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
		removeLuaSprite('cup_jumpscare', true)
		removeLuaSprite('Grainshit', true)
		removeLuaSprite('CUpheqdshid', true)
		removeLuaSprite('dark', true)
	end
	if tag == 'static_clear' then
		addLuaSprite('static', false);
		doTweenAlpha('camera_fade_out1', 'camHUD', 0, 0.001)
		doTweenAlpha('camera_fade_out2', 'camGame', 0, 0.001)
		doTweenAlpha('static_fade_out', 'static', 0, 1)
		removeLuaSprite('cup_jumpscare', true)
		removeLuaSprite('Grainshit', true)
		removeLuaSprite('CUpheqdshid', true)
		removeLuaSprite('dark', true)
		addLuaText('clear')
	end
	if tag == 'endSong' then
		playMusic('cuphead/fuck you', 1, true)
	end
	if tag == 'endSong_clear' then
		endSong()
	end
end
