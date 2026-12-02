function onCreate() 
    for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'sans_shadow_sings' then

            setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)

            setPropertyFromGroup('unspawnNotes', i, 'rgbShader.enabled', false)
        end
    end
end