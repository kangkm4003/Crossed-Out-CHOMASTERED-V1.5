function onEvent(name, value1, value2)
    if name == 'bruh' then
        if value1 == '1' then
            triggerEvent('Camera Follow Pos', '520', '700');
            triggerEvent('Camera_Zoom', '0.75', '1');
            doTweenAlpha('Getting_serious Appear', 'Getting_serious', 1, 0.5)
            doTweenY('Gs Yscale', 'Getting_serious.scale', 1.5, 1.5, 'QuartOut');
            doTweenX('Gs Xscale', 'Getting_serious.scale', 1.5, 1.5, 'QuartOut');
        end

        if value1 == '2' then
            triggerEvent('Camera_Zoom', '0.85', '1');
            doTweenY('Gs Yscale', 'Getting_serious.scale', 1, 1.5, 'QuartOut');
            doTweenX('Gs Xscale', 'Getting_serious.scale', 1, 1.5, 'QuartOut');

            doTweenAlpha('healthBarBG', 'healthBarBG', 0.7, 1.5)
            doTweenAlpha('healthBar', 'healthBar', 0.7, 1.5)
            doTweenAlpha('iconP1', 'iconP1', 0.7, 1.5)
            noteTweenAlpha('bfTween1', 4, 0,7, 1.5, 'QuartOut')
            noteTweenAlpha('bfTween2', 5, 0,7, 1.5, 'QuartOut')
            noteTweenAlpha('bfTween3', 6, 0,7, 1.5, 'QuartOut')
            noteTweenAlpha('bfTween4', 7, 0,7, 1.5, 'QuartOut')
        end

        if value1 == '3' then
            triggerEvent('Camera_Zoom', '0.95', '1');
            doTweenY('Gs Yscale', 'Getting_serious.scale', 0.7, 1.5, 'QuartOut');
            doTweenX('Gs Xscale', 'Getting_serious.scale', 0.7, 1.5, 'QuartOut');

            doTweenAlpha('healthBarBG', 'healthBarBG', 0.5, 1.5)
            doTweenAlpha('healthBar', 'healthBar', 0.5, 1.5)
            doTweenAlpha('iconP1', 'iconP1', 0.5, 1.5)
            noteTweenAlpha('bfTween1', 4, 0,5, 1.5, 'QuartOut')
            noteTweenAlpha('bfTween2', 5, 0,5, 1.5, 'QuartOut')
            noteTweenAlpha('bfTween3', 6, 0,5, 1.5, 'QuartOut')
            noteTweenAlpha('bfTween4', 7, 0,5, 1.5, 'QuartOut')
        end

        if value1 == 'no' then
            triggerEvent('Camera Follow Pos', '', '');
            doTweenY('Gs Ygone', 'Getting_serious.scale', 3.5, 1, 'QuartOut');
            doTweenX('Gs Xgone', 'Getting_serious.scale', 3.5, 1, 'QuartOut');

            doTweenAlpha('healthBarBG', 'healthBarBG', 1, 1)
            doTweenAlpha('healthBar', 'healthBar', 1, 1)
            doTweenAlpha('iconP1', 'iconP1', 1, 1)
            noteTweenAlpha('bfTween1', 4, 1, 1, 'QuartOut')
            noteTweenAlpha('bfTween2', 5, 1, 1, 'QuartOut')
            noteTweenAlpha('bfTween3', 6, 1, 1, 'QuartOut')
            noteTweenAlpha('bfTween4', 7, 1, 1, 'QuartOut')
        end

        if value1 == 'back' then
            triggerEvent('Camera Follow Pos', '', '');
            triggerEvent('Camera_Zoom', '0.45', '1')
            doTweenY('Gs Ygone', 'Getting_serious.scale', 3.5, 1, 'QuartOut');
            doTweenX('Gs Xgone', 'Getting_serious.scale', 3.5, 1, 'QuartOut');

            doTweenAlpha('healthBarBG', 'healthBarBG', 1, 1)
            doTweenAlpha('healthBar', 'healthBar', 1, 1)
            doTweenAlpha('iconP1', 'iconP1', 1, 1)
            noteTweenAlpha('bfTween1', 4, 1, 1, 'QuartOut')
            noteTweenAlpha('bfTween2', 5, 1, 1, 'QuartOut')
            noteTweenAlpha('bfTween3', 6, 1, 1, 'QuartOut')
            noteTweenAlpha('bfTween4', 7, 1, 1, 'QuartOut')
        end
    end
end

function onCreate()
    makeLuaSprite('Getting_serious', 'effect/Serious', -2700, -1540);
    setObjectCamera('Getting_serious','hud');
    scaleObject('Getting_serious', 3.5, 3.5);
    addLuaSprite('Getting_serious', false);
    setProperty("Getting_serious.alpha", 0) 
end

function onTweenCompleted(tag)
    if tag == 'Gs Ygone' then
        doTweenAlpha('Getting_serious Gone', 'Getting_serious', 0, 2)
    end
end