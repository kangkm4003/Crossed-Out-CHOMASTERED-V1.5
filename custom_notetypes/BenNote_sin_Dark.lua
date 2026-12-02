function onCreate()
    health = getProperty('health')
    for i = 0, getProperty('unspawnNotes.length')-1 do
    
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'BenNote_sin_Dark' then -- try name in file in same name (in lua)

            setPropertyFromGroup('unspawnNotes', i, 'texture', 'effect/bendy/BendyShadowNoteDark')

            setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true);
             
            setPropertyFromGroup('unspawnNotes', i, 'rgbShader.enabled', false)

            setPropertyFromGroup('unspawnNotes', i, 'noteSplashData.texture', 'noteSplashes/noteSplashes-Ink');
        end
    end
end