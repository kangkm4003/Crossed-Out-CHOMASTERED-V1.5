function onCreate()
    health = getProperty('health')
    for i = 0, getProperty('unspawnNotes.length')-1 do
    
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'SanNote_Orenge' then -- try name in file in same name (in lua)

            setPropertyFromGroup('unspawnNotes', i, 'texture', 'effect/sans/NOTE_Orange_assets'); -- texture only need xml file. also, try edit png file or xml file.

            setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', false);
             
            setPropertyFromGroup('unspawnNotes', i, 'rgbShader.enabled', false)

            setPropertyFromGroup('unspawnNotes', i, 'noteSplashData.texture', 'noteSplashes/noteSplashes-Orenge');
        end
    end
end

function noteMiss(id, direction, noteType, isSustainNote)
    if noteType == 'SanNote_Orenge' then 
        if not isSustainNote then
            setProperty('health', getProperty('health') - 0.75)
            playSound('sans/hurt') 
            addMisses(1)
            characterPlayAnim('boyfriend', 'hurt', false);
            characterPlayAnim('boyfriend', 'OuchBonesinmyAss instance', false);
        end
    end
end