function onCreate() 
    for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Cuphead sings-alt' then

            setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)

            setPropertyFromGroup('unspawnNotes', i, 'texture', 'noteSkins/NOTE_cup')

            setPropertyFromGroup('unspawnNotes', i, 'rgbShader.enabled', false)
        end
    end
end