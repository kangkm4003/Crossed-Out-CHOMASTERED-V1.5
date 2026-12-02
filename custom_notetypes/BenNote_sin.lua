inked = 0

function onCreate()
    health = getProperty('health')
    for i = 0, getProperty('unspawnNotes.length')-1 do
    
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'BenNote_sin' then -- try name in file in same name (in lua)

            setPropertyFromGroup('unspawnNotes', i, 'texture', 'effect/bendy/NOTE_sin')

            setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true);
             
            setPropertyFromGroup('unspawnNotes', i, 'rgbShader.enabled', false)

            setPropertyFromGroup('unspawnNotes', i, 'noteSplashData.texture', 'noteSplashes/noteSplashes-Ink');
        end
    end

    makeLuaSprite('Damage01', 'effect/bendy/Damage01', 0, 0);
	setScrollFactor('Damage01', 0, 0);
	scaleObject('Damage01', 0.7, 0.7);
    setObjectCamera('Damage01','Other');
    addLuaSprite('Damage01', true);
    setProperty("Damage01.alpha", 0);

    makeLuaSprite('Damage02', 'effect/bendy/Damage02', 0, 0);
	setScrollFactor('Damage02', 0, 0);
	scaleObject('Damage02', 0.7, 0.7);
    setObjectCamera('Damage02','Other');
    addLuaSprite('Damage02', true);
    setProperty("Damage02.alpha", 0);

    makeLuaSprite('Damage03', 'effect/bendy/Damage03', 0, 0);
	setScrollFactor('Damage03', 0, 0);
	scaleObject('Damage03', 0.7, 0.7);
    setObjectCamera('Damage03','Other');
    addLuaSprite('Damage03', true);
    setProperty("Damage03.alpha", 0);

    makeLuaSprite('Damage04', 'effect/bendy/Damage04', 0, 0);
	setScrollFactor('Damage04', 0, 0);
	scaleObject('Damage04', 0.7, 0.7);
    setObjectCamera('Damage04','Other');
    addLuaSprite('Damage04', true);
    setProperty("Damage04.alpha", 0);
end

function goodNoteHit(id, noteData, noteType, isSustainNote)
    if noteType == 'BenNote_sin' or noteType == 'BenNote_sin_Dark' then -- try name in file in same name (in lua)
        SinNoteRandomStuff = math.random(1, 3)
            if SinNoteRandomStuff == 1 then
                playSound('bendy/flash0', 0.7)
                playSound('bendy/inked', 0.7)
            end

            if SinNoteRandomStuff == 2 then
                playSound('bendy/flash1', 0.7)
                playSound('bendy/inked', 0.7)
            end

            if SinNoteRandomStuff == 3 then
                playSound('bendy/flash2', 0.7)
                playSound('bendy/inked', 0.7)
            end
        setProperty('health', getProperty('health') - 1)
        addMisses(1)
        setProperty('combo', 0)
        inked = inked + 1
    end

    if noteType == 'BenNote_ink' or noteType == 'BenNote_ink_Dark' then
        setProperty('health', getProperty('health') - 0.23)
        addMisses(1)
        playSound('bendy/inked', 0.7)
        setProperty('combo', 0)
        inked = inked + 1
    end

    if noteType == 'BenNote_ink' or noteType == 'BenNote_ink_Dark' or noteType == 'BenNote_sin' or noteType == 'BenNote_sin_Dark' then
        if inked == 1 then
            setProperty("Damage01.alpha", 1);
            runTimer('inked', 3)
        end

        if inked == 2 then
            setProperty("Damage01.alpha", 0)
            setProperty("Damage02.alpha", 1)
            runTimer('inked', 3)
        end

        if inked == 3 then
            setProperty("Damage02.alpha", 0)
            setProperty("Damage03.alpha", 1)
            runTimer('inked', 2)
        end

        if inked == 4 then
            setProperty("Damage03.alpha", 0)
            setProperty("Damage04.alpha", 1)
            runTimer('inked', 2)
        end
    end
end

function onTimerCompleted(tag)
	if tag == "inked" then
	    doTweenAlpha('Damage01', 'Damage01', 0, 2, 'linear')
        doTweenAlpha('Damage02', 'Damage02', 0, 2, 'linear')
        doTweenAlpha('Damage03', 'Damage03', 0, 2, 'linear')
        doTweenAlpha('Damage04', 'Damage04', 0, 2, 'linear')
	end
end

function onTweenCompleted(tag)
    if tag == "Damage01" or tag == "Damage02" or tag == "Damage03" or tag == "Damage04" then
	    inked = 0
	end
end