function onCreate()
    health = getProperty('health')
    for i = 0, getProperty('unspawnNotes.length')-1 do
    
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'SanNote_Blue' then -- try name in file in same name (in lua)

            setPropertyFromGroup('unspawnNotes', i, 'texture', 'effect/sans/NOTE_Blue_assets'); -- texture only need xml file. also, try edit png file or xml file.

            setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true);
             
            setPropertyFromGroup('unspawnNotes', i, 'rgbShader.enabled', false)

            setPropertyFromGroup('unspawnNotes', i, 'noteSplashData.texture', 'noteSplashes/noteSplashes-Blue');
        end
    end
end

function goodNoteHit(id, noteData, noteType, isSustainNote)
    if noteType == 'SanNote_Blue' then -- try name in file in same name (in lua)
        if not isSustainNote then
            setProperty('health', getProperty('health') - 0.75)
            setProperty('combo', 0)
            playSound('sans/hurt') -- missnote3 will play the sound if the note type gets touched.
            addMisses(1)
            characterPlayAnim('boyfriend', 'hurt', false); -- you can edit like animation if you want to.
            characterPlayAnim('boyfriend', 'OuchBonesinmyAss instance', false);
        end

        if isSustainNote then
            setProperty('health', getProperty('health') - 0.0705)
        end
    end
end