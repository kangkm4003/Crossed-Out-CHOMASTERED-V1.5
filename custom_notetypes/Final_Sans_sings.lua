function onCreate() 
    for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Final_Sans_sings' then

            setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)
        end
    end
end