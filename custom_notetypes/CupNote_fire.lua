function onCreate()
    health = getProperty('health')
    for i = 0, getProperty('unspawnNotes.length')-1 do
    
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'CupNote_fire' then -- try name in file in same name (in lua)
            if downscroll then
                setPropertyFromGroup('unspawnNotes', i, 'texture', 'effect/cuphead/NOTE_fire-downscroll'); -- texture only need xml file. also, try edit png file or xml file.
            end
            if not downscroll then
                setPropertyFromGroup('unspawnNotes', i, 'texture', 'effect/cuphead/NOTE_fire'); -- texture only need xml file. also, try edit png file or xml file.
            end

            setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true);
             
            setPropertyFromGroup('unspawnNotes', i, 'rgbShader.enabled', false)

            setPropertyFromGroup('unspawnNotes', i, 'noteSplashData.texture', 'noteSplashes/noteSplashes-fire');
        end
    end
end

function goodNoteHit(id, noteData, noteType, isSustainNote)
    if noteType == 'CupNote_fire' then -- try name in file in same name (in lua)
        setProperty('health', getProperty('health') - 1.5)
        setProperty('combo', 0)
        playSound('cuphead/burnSound') -- missnote3 will play the sound if the note type gets touched.
        addMisses(1)
        characterPlayAnim('boyfriend', 'hurt', false); -- you can edit like animation if you want to.
        characterPlayAnim('boyfriend', 'OuchBonesinmyAss instance', false);
    end
end