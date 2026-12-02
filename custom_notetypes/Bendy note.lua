function onCreate() 
	for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Bendy note' then

            setPropertyFromGroup('unspawnNotes', i, 'texture', 'noteSkins/NOTE_nm_run_notes')

            setPropertyFromGroup('unspawnNotes', i, 'rgbShader.enabled', false)
        end
    end
end