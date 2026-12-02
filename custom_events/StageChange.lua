function onEvent(name, value1, value2)
	if name == 'StageChange' then
        if value1 == 'Cup1' then
            doTweenAlpha('serious', 'serious', 0.5, 0.5)
        end

        if value1 == 'Cup2' then
            triggerEvent('Change Character', 'dad', 'cuphead_angry')

            if botPlay == false then
                triggerEvent('Change Character', 'bf', 'bf_cuphead_2')
            end

            if botPlay == true then
                setProperty('boyfriend.color', '6F789E')
            end

            cameraFlash('camOther', 'FFFFFF', '1');

            addLuaSprite('CH-RN-00', false);
            addLuaSprite('CH-RN-01', false);
            addLuaSprite('CH-RN-02', false);
            addLuaSprite('NewRAINLayer01', true);
            addLuaSprite('NewRAINLayer02', true);
            

            removeLuaSprite('BG-00', true)
            removeLuaSprite('BG-01', true)
            removeLuaSprite('Foreground', true)

            setProperty('cuphealthbar.alpha', 1)
		    setProperty('healthBar.alpha', 1)
            setProperty('iconP1.alpha', 1)
	    	setProperty('iconP2.alpha', 1)
            setProperty('serious.alpha', 0)
        end

        if value1 == 'San1' then
            triggerEvent('Change Character', 'dad', 'sans_normal')
            triggerEvent('ChangeStrum', 'Other', '')

            if botPlay == false then
                triggerEvent('Change Character', 'bf', 'bf_sans_1')
                triggerEvent('set_bf_position', '100', '600')
            end

            if botPlay == true then
                setProperty('boyfriend.color', 'EF8F3B')
                triggerEvent('set_bf_position', '100', '520');
            end

            triggerEvent('Camera_Zoom', '0.85', '2')
            cameraFlash('camOther', 'FFFFFF', '1');

            addLuaSprite('hall', false);

            removeLuaSprite('serious', true)
            removeLuaSprite('CH-RN-00', true)
            removeLuaSprite('CH-RN-01', true)
            removeLuaSprite('CH-RN-02', true)
            removeLuaSprite('CUpheqdshid', true)
            removeLuaSprite('Grainshit', true)
            removeLuaSprite('NewRAINLayer01', true)
            removeLuaSprite('NewRAINLayer02', true)

            setProperty('cuphealthbar.alpha', 0)
		    setProperty('healthBar.alpha', 0)
            setProperty('iconP1.alpha', 0)
	    	setProperty('iconP2.alpha', 0)
        end

        if value1 == 'San2' then
            triggerEvent('Camera_Zoom', '0.85', '0.01')
            cameraFlash('camOther', 'FFFFFF', '1');

            setProperty('health', 1)

            setProperty('healthBarBG.alpha', 1)
		    setProperty('healthBar.alpha', 1)
            setProperty('iconP1.alpha', 1)
	    	setProperty('iconP2.alpha', 1)
        end

        if value1 == 'San3' then
            triggerEvent('undertale', 'Dark', 'not')
            triggerEvent('Change Character', 'dad', 'sans_ut')

            if botPlay == false then
                triggerEvent('Change Character', 'bf', 'bf_sans_2');
                triggerEvent('set_bf_position', '-800', '1150');
            end

            if botPlay == true then
                doTweenColor('San3 bot', 'boyfriend', 'FFFFFE', 0.01, 'linear')
                triggerEvent('set_bf_position', '-800', '1150');
            end

            triggerEvent('Camera_Zoom', '0.65', '0.01')
            cameraFlash('camOther', 'FFFFFF', '1');

            noteTweenAlpha('dadTween1', 0, 1, 0.01, 'linear')
            noteTweenAlpha('dadTween2', 1, 1, 0.01, 'linear')
            noteTweenAlpha('dadTween3', 2, 1, 0.01, 'linear')
            noteTweenAlpha('dadTween4', 3, 1, 0.01, 'linear')

            addLuaSprite('battle', false)
            setProperty('battle.alpha', 1)

            setProperty('hall.alpha', 0)
            setProperty('showComboNum', true)
            setProperty('showRating', true)
        end

        if value1 == 'San4' then
            triggerEvent('undertale', 'Dark Sound', 'not')
            triggerEvent('Change Character', 'dad', 'sans_serious')
            triggerEvent('Change Character', 'bf', 'chara');
            triggerEvent('set_bf_position', '100', '600');
            triggerEvent('Camera_Zoom', '0.85', '1')

            addLuaSprite('halldark', false);

            removeLuaSprite('battle', true)

            setProperty('Cuphead Pissed.alpha', 1)
            setProperty('hall.alpha', 0)
            setProperty('battle.alpha', 0)
        end

        if value1 == 'Guitar' then
            triggerEvent('Change Character', 'bf', 'bf_Guitar');
            triggerEvent('set_bf_position', '100', '600');
            triggerEvent('move_bf_Y', '1000', '3');
            playSound('sans/utDie', 0.5)

            addLuaSprite('Chara', false);
            setProperty("Chara.alpha",1);
            objectPlayAnimation('Chara','gdgdg instance', false)

            setProperty("boyfriend.alpha",0.5)
        end

        if value1 == 'Guitar2' then
            cameraFlash('camGame', 'FFFFFF', '2')
            triggerEvent('Camera_Zoom', '0.85', '0.01')
            triggerEvent('Camera Follow Pos', '', '')

            removeLuaSprite('Chara', true)


            noteTweenAlpha('dadTween1', 0, 0, 2, 'linear');
            noteTweenAlpha('dadTween2', 1, 0, 2, 'linear');
            noteTweenAlpha('dadTween3', 2, 0, 2, 'linear');
            noteTweenAlpha('dadTween4', 3, 0, 2, 'linear');
            setProperty("boyfriend.alpha",1)
            doTweenAlpha('halldark', 'halldark', 0, 2, 'linear')
            doTweenAlpha('dad', 'dad', 0, 2, 'linear')
            doTweenAlpha('Cuphead Pissed', 'Cuphead Pissed', 0, 2, 'linear')
            doTweenAlpha('healthBarBG', 'healthBarBG', 0, 2, 'linear')
            doTweenAlpha('healthBar', 'healthBar', 0, 2, 'linear')
            doTweenAlpha('iconP1', 'iconP1', 0, 2, 'linear')
            doTweenAlpha('iconP2', 'iconP2', 0, 2, 'linear')
        end

        if value1 == 'Ben1' then
            cameraFlash('camOther', '000000', '2')
            triggerEvent('Camera_Zoom', '0.65', '0.01')
            triggerEvent('Change Character', 'dad', 'bendy')
            triggerEvent('Change Character', 'bf', 'bf_bendy_1');
            triggerEvent('set_bf_position', '500', '600');

            addLuaSprite('BACKBACKgROUND', false);
            addLuaSprite('Fuck_the_hallway', false);
            setProperty("Fuck_the_hallway.alpha",0);
            addLuaSprite('BackgroundwhereDEEZNUTSfitINYOmOUTH', false);
            addLuaSprite('MidGrounUTS', false);
	        addLuaSprite('dark', true)

            removeLuaSprite('Cuphead Pissed', true)

            noteTweenAlpha('dadTween1', 0, 1, 0.01, 'linear');
            noteTweenAlpha('dadTween2', 1, 1, 0.01, 'linear');
            noteTweenAlpha('dadTween3', 2, 1, 0.01, 'linear');
            noteTweenAlpha('dadTween4', 3, 1, 0.01, 'linear');
            setProperty("boyfriend.alpha",1)
            setProperty("dad.alpha",1)
        end

        if value1 == 'Ben1.5' then
            triggerEvent('Camera Follow Pos', '-300', '500')
            setProperty("Fuck_the_hallway.alpha",1);
            objectPlayAnimation('Fuck_the_hallway','Loop01 instance', true)

            doTweenX('BACKBACKgROUND', 'BACKBACKgROUND', -6000, 2, 'linear')
            doTweenX('BackgroundwhereDEEZNUTSfitINYOmOUTH', 'BackgroundwhereDEEZNUTSfitINYOmOUTH', -6600, 2, 'linear')
            doTweenX('MidGrounUTS', 'MidGrounUTS', -7200, 2, 'linear')
            doTweenX('bendyposx', 'dad', -3000, 0.85, 'linear')
            doTweenAlpha('BACKBACKgROUNDalpha', 'BACKBACKgROUND', 0, 2, 'linear')
            doTweenAlpha('BackgroundwhereDEEZNUTSfitINYOmOUTHalpha', 'BackgroundwhereDEEZNUTSfitINYOmOUTH', 0, 2, 'linear')
            doTweenAlpha('MidGrounUTSalpha', 'MidGrounUTS', 0, 1, 'linear')

            noteTweenX('dadTween1', 0, defaultOpponentStrumX0 - 600, 0.6, 'linear')
            noteTweenX('dadTween2', 1, defaultOpponentStrumX1 - 600, 0.6, 'linear')
            noteTweenX('dadTween3', 2, defaultOpponentStrumX2 - 600, 0.6, 'linear')
            noteTweenX('dadTween4', 3, defaultOpponentStrumX3 - 600, 0.6, 'linear')

            setProperty('health', 2);
            setProperty("healthBar.alpha",1)
            setProperty('iconP1.alpha', 1)
            setProperty('iconP2.alpha', 1)
        end

        if value1 == 'Ben2' then
            setProperty("dad.x",-3000);
            triggerEvent('Camera Follow Pos', '', '')


        end

        if value1 == 'Bendy appear' then
            doTweenX('bendyposx2', 'dad', -1000, 5, 'QuartOut')

            noteTweenX('dadTween1', 0, defaultOpponentStrumX0, 5, 'QuartOut');
            noteTweenX('dadTween2', 1, defaultOpponentStrumX1, 5, 'QuartOut');
            noteTweenX('dadTween3', 2, defaultOpponentStrumX2, 5, 'QuartOut');
            noteTweenX('dadTween4', 3, defaultOpponentStrumX3, 5, 'QuartOut');
        end

        if value1 == 'Ben3' then
            
            triggerEvent('Change Character', 'bf', 'bf_bendy_3')
            triggerEvent('ChangeStrum', 'Ben', '')
            setProperty("dad.x", bendyfarstage)

            setProperty("Fuck_the_hallway.alpha",0)
            addLuaSprite('Fuck_the_hallway2', false);
            objectPlayAnimation('Fuck_the_hallway2','Tunnel instance',false)

            removeLuaSprite('BACKBACKgROUND', true)
            removeLuaSprite('BackgroundwhereDEEZNUTSfitINYOmOUTH', true)
            removeLuaSprite('MidGrounUTS', true)

        end

        if value1 == 'FINAL_Cup' then
            triggerEvent('Camera Follow Pos', '', ''); --are you looking for change character? it's in bendy_run script
            triggerEvent('Camera_Zoom', '0.65', '0.01')
            triggerEvent('ChangeStrum', 'Other', '')
            
            removeLuaSprite('dark', true)
            setProperty('iconP2.alpha', 0)

            noteTweenAlpha('dadTween1', 0, 0, 0.01, 'linear');
            noteTweenAlpha('dadTween2', 1, 0, 0.01, 'linear');
            noteTweenAlpha('dadTween3', 2, 0, 0.01, 'linear');
            noteTweenAlpha('dadTween4', 3, 0, 0.01, 'linear');

            addLuaSprite('Final_Stars3', false);
            addLuaSprite('Final_Stars4', false);
            addLuaSprite('Final_Stars5', false);
            addLuaSprite('Final_Stars6', false);
            addLuaSprite('Final_Base1', false);
            addLuaSprite('Final_Base2', false);

            removeLuaSprite('Fuck_the_hallway2', true)
            setProperty("Fuck_the_hallway.alpha",0)
        end

        if value1 == 'FINAL_San1' then
            addLuaSprite('sansappear', false);
            setProperty("sansappear.alpha",1)
            playSound('sans/UTsound', 2)
        end

        if value1 == 'FINAL_San2' then
            setProperty("sansappear.alpha",0)
            playSound('sans/UTsound', 2)
            setProperty("Final_Sans.alpha",1);
        end

        if value1 == 'FINAL_Ben' then
            playSound('bendy/nmbendy_land',1)
            triggerEvent('Screen Shake', '0.3, 0.05', '0.3, 0.05')
            setProperty("Final_Bendy.alpha",1)
        end

        if value1 == 'FINAL_Run' then
            cameraFlash('camHud', 'FFFFFF', '2')
            triggerEvent('Camera_Zoom', '0.45', '0.01')
            triggerEvent('bruh', 'no', '')
        end
    end
end

function onCreate()
    makeLuaSprite('sansappear', 'effect/Dark', 0, 0);
    setObjectCamera('sansappear','Other');
end