function onCreate() 
	for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'parry note' then

            setPropertyFromGroup('unspawnNotes', i, 'texture', 'effect/cuphead/NOTE_parry')

            setPropertyFromGroup('unspawnNotes', i, 'rgbShader.enabled', false)

            setPropertyFromGroup('unspawnNotes', i, 'noteSplashData.texture', 'noteSplashes/noteSplashes-Parry');
        end
    end
end