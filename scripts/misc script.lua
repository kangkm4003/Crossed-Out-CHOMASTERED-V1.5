function onStartCountdown() -- change window name
    if songName == 'crossed-out' then
        setPropertyFromClass("openfl.Lib", "application.window.title", "Psych Engine - Choma41 - Crossed Out CHOMASTERED ["..difficultyName.."]" )
    end
	if songName == 'devils-gambit' then
		setPropertyFromClass("openfl.Lib", "application.window.title", "Psych Engine - Zeroh - Devil`s Gambit ["..difficultyName.."]" )
	end
	if songName == 'final-time' then
		setPropertyFromClass("openfl.Lib", "application.window.title", "Psych Engine - OneQuart - FINAL TIME ["..difficultyName.."]" )
	end

	if stringStartsWith(version, '0.6') then --if your physic engine version is lower then 0.7.X , this will activate
		exitSong()
	end
end

function onDestroy()
    setPropertyFromClass("openfl.Lib", "application.window.title", "Friday Night Funkin': Psych Engine" )
end

function onPause()
	if songName == 'crossed-out' then
		setPropertyFromClass("openfl.Lib", "application.window.title", "Psych Engine - Choma41 - Crossed Out CHOMASTERED ["..difficultyName.."] - PAUSE" )
	end
	if songName == 'devils-gambit' then
		setPropertyFromClass("openfl.Lib", "application.window.title", "Psych Engine - Zeroh - Devil`s Gambit ["..difficultyName.."] - PAUSE" )
	end
	if songName == 'final-time' then
		setPropertyFromClass("openfl.Lib", "application.window.title", "Psych Engine - OneQuart - FINAL TIME ["..difficultyName.."] - PAUSE" )
	end
end

function onResume()
	if songName == 'crossed-out' then
		setPropertyFromClass("openfl.Lib", "application.window.title", "Psych Engine - Choma41 - Crossed Out CHOMASTERED ["..difficultyName.."]" )
	end
	if songName == 'devils-gambit' then
		setPropertyFromClass("openfl.Lib", "application.window.title", "Psych Engine - Zeroh - Devil`s Gambit ["..difficultyName.."]" )
	end
	if songName == 'final-time' then
		setPropertyFromClass("openfl.Lib", "application.window.title", "Psych Engine - OneQuart - FINAL TIME ["..difficultyName.."]" )
	end
end


function onCreate()
	makeLuaSprite('credit', 'effect/musicBar', 1350, 525)
	setObjectCamera('credit', 'other')
	setProperty('credit.alpha', 0.75)
	if songName == 'final-time' then
		setProperty('introSoundsSuffix', '-sans')
	end
	if songName == 'crossed-out' then
		makeLuaText('credit_text', 'Choma41 - Crossed Out CHOMASTERED', 0, 1410, 535)
		setTextSize('credit_text', 30)
		setTextFont('credit_text', 'memphis.otf')
		setObjectCamera('credit_text', 'other')
	end
	if songName == 'devils-gambit' then
		makeLuaText('credit_text', 'Zeroh - Devils Gambit REMIX', 0, 1410, 535)
		setTextSize('credit_text', 30)
		setTextFont('credit_text', 'memphis.otf')
		setObjectCamera('credit_text', 'other')
	end
	if songName == 'final-time' then
		makeLuaText('credit_text', 'OneQuart - FINAL TIME (Bad Time REMIX)', 0, 1410, 535)
		setTextSize('credit_text', 30)
		setTextFont('credit_text', 'memphis.otf')
		setObjectCamera('credit_text', 'other')
	end
	if songName == 'crossed-out' then
		initLuaShader("cuphead-shader")
		makeLuaSprite("temporaryShader", screenWidth, screenHeight)

		setSpriteShader("temporaryShader", "cuphead-shader") ----shader from https://gamebanana.com/tools/11481
		addHaxeLibrary("ShaderFilter", "openfl.filters")
		runHaxeCode([[
			trace(ShaderFilter);
			game.camGame.setFilters([new ShaderFilter(game.getLuaObject("temporaryShader").shader)]);
			game.camHUD.setFilters([new ShaderFilter(game.getLuaObject("temporaryShader").shader)]);
			game.camOther.setFilters([new ShaderFilter(game.getLuaObject("temporaryShader").shader)]);
		]])
	end
end

function onCreatePost()
	setProperty('camGame.scroll.y', -100)
    setProperty('camGame.scroll.x', -600)

	if songName == 'crossed-out' or songName == 'devils-gambit' then
		for i = 0, getProperty('opponentStrums.length')-1 do
			setPropertyFromGroup('opponentStrums', i, 'texture', 'noteskins/NOTE_cup'); 
			setPropertyFromGroup('playerStrums', i, 'texture', 'noteskins/NOTE_cup');
		end
	end
end

function onCountdownTick(counter)
	if counter == 2 then
		addLuaText('credit_text')
		addLuaSprite('credit')

		doTweenX('credit', 'credit', 500, 1, 'QuartOut')
		doTweenX('credit_text', 'credit_text', 560, 1, 'QuartOut')
		runTimer('credit_gone', 2)
	end
end

function onEvent(name, value1, value2) --change strum
	if name == 'ChangeStrum' then
        if value1 == 'Cup' then
			for i = 0, getProperty('opponentStrums.length')-1 do
				setPropertyFromGroup('opponentStrums', i, 'texture', 'noteskins/NOTE_cup'); 
				setPropertyFromGroup('playerStrums', i, 'texture', 'noteskins/NOTE_cup');
			end
		end

		if value1 == 'Other' then
			for i = 0, getProperty('opponentStrums.length')-1 do
				setPropertyFromGroup('opponentStrums', i, 'texture', 'noteskins/NOTE_assets-classic'); 
				setPropertyFromGroup('playerStrums', i, 'texture', 'noteskins/NOTE_assets-classic');
			end
		end

		if value1 == 'Ben' then
			for i = 0, getProperty('opponentStrums.length')-1 do
				setPropertyFromGroup('opponentStrums', i, 'texture', 'noteskins/NOTE_nm_run_notes'); 
				setPropertyFromGroup('playerStrums', i, 'texture', 'noteskins/NOTE_nm_run_notes');

			end
		end
	end

	if name == 'StageChange' then
        if value1 == 'San1' then
            setProperty('camGame.filtersEnabled', false)
            setProperty('camHUD.filtersEnabled', false)
            setProperty('camOther.filtersEnabled', false)
        end
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'credit_gone' then
		doTweenX('credit_text_gone', 'credit_text', 1410, 1, 'QuartIn')
		doTweenX('credit_gone', 'credit', 1350, 1, 'QuartIn')
	end
end

function onTweenCompleted(tag)
	if tag == 'credit_gone' then
		removeLuaSprite('credit', true)
		removeLuaText('credit_text', true)
	end
end

function goodNoteHit(id, direction, noteType, isSustainNote) --indie cross anim thing
	if isSustainNote then
		if getProperty('boyfriend.animation.curAnim.name') == 'singLEFT' or getProperty('boyfriend.animation.curAnim.name') == 'singRIGHT' or getProperty('boyfriend.animation.curAnim.name') == 'singUP' or getProperty('boyfriend.animation.curAnim.name') == 'singDOWN' then
			if boyfriendName ~= 'bf_Guitar' and boyfriendName ~= 'bf_bendy_2' and boyfriendName ~= 'bf_bendy_3' and boyfriendName ~= 'bf-super' then
				setProperty('boyfriend.animation.curAnim.curFrame', 2)
			end
		end
	end
	if noteType == 'bf_shadow_sings' or noteType == 'bf_shadow_sings2' then
		if isSustainNote then
			if getProperty('BF_NM_SHADOW.animation.curAnim.name') == 'singLEFT' or getProperty('BF_NM_SHADOW.animation.curAnim.name') == 'singRIGHT' or getProperty('BF_NM_SHADOW.animation.curAnim.name') == 'singUP' or getProperty('BF_NM_SHADOW.animation.curAnim.name') == 'singDOWN' then
				setProperty('BF_NM_SHADOW.animation.curAnim.curFrame', 2)
			end
		end
	end
end

function goodNoteHitPost(id, direction, noteType, isSustainNote)
	if isSustainNote then
		if getProperty('boyfriend.animation.curAnim.name') == 'singLEFT' or getProperty('boyfriend.animation.curAnim.name') == 'singRIGHT' or getProperty('boyfriend.animation.curAnim.name') == 'singUP' or getProperty('boyfriend.animation.curAnim.name') == 'singDOWN' then
			if boyfriendName ~= 'bf_Guitar' and boyfriendName ~= 'bf_bendy_2' and boyfriendName ~= 'bf_bendy_3' and boyfriendName ~= 'bf-super' then
				setProperty('boyfriend.animation.curAnim.curFrame', 2)
			end
		end
	end
	if noteType == 'bf_shadow_sings' or noteType == 'bf_shadow_sings2' then
		if isSustainNote then
			if getProperty('BF_NM_SHADOW.animation.curAnim.name') == 'singLEFT' or getProperty('BF_NM_SHADOW.animation.curAnim.name') == 'singRIGHT' or getProperty('BF_NM_SHADOW.animation.curAnim.name') == 'singUP' or getProperty('BF_NM_SHADOW.animation.curAnim.name') == 'singDOWN' then
				setProperty('BF_NM_SHADOW.animation.curAnim.curFrame', 2)
			end
		end
	end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
	if isSustainNote then
		if getProperty('dad.animation.curAnim.name') == 'singLEFT' or getProperty('dad.animation.curAnim.name') == 'singRIGHT' or getProperty('dad.animation.curAnim.name') == 'singUP' or getProperty('dad.animation.curAnim.name') == 'singDOWN' then
			if dadName ~= 'bendy_run' and dadName ~= 'bendy_run_dark' then
				setProperty('dad.animation.curAnim.curFrame', 2)
			end
		end
		if getProperty('Final_Bendy.animation.curAnim.name') == 'singLEFT' or getProperty('Final_Bendy.animation.curAnim.name') == 'singRIGHT' or getProperty('Final_Bendy.animation.curAnim.name') == 'singUP' or getProperty('Final_Bendy.animation.curAnim.name') == 'singDOWN' then
			setProperty('Final_Bendy.animation.curAnim.curFrame', 2)
		end
	end
end

function opponentNoteHitPost(id, direction, noteType, isSustainNote)
	if isSustainNote then
		if getProperty('dad.animation.curAnim.name') == 'singLEFT' or getProperty('dad.animation.curAnim.name') == 'singRIGHT' or getProperty('dad.animation.curAnim.name') == 'singUP' or getProperty('dad.animation.curAnim.name') == 'singDOWN' then
			if dadName ~= 'bendy_run' and dadName ~= 'bendy_run_dark' then
				setProperty('dad.animation.curAnim.curFrame', 2)
			end
		end
		if getProperty('Final_Bendy.animation.curAnim.name') == 'singLEFT' or getProperty('Final_Bendy.animation.curAnim.name') == 'singRIGHT' or getProperty('Final_Bendy.animation.curAnim.name') == 'singUP' or getProperty('Final_Bendy.animation.curAnim.name') == 'singDOWN' then
			setProperty('Final_Bendy.animation.curAnim.curFrame', 2)
		end
	end
end