cup_pea_FX_posX = -420
cup_pea_FX_posY = 630
cup_pea_posX = -400
cup_pea_posY = 410

cup_card_posX = 1000
cup_card_posY = 0

function onCreate()
    makeAnimatedLuaSprite('cup_pea0', 'effect/cuphead/Cupheadshoot', cup_pea_FX_posX, cup_pea_FX_posY)
    addAnimationByPrefix('cup_pea0', 'cup_pea_shot0','BulletFlashFX instance 1', 24, false)

	makeAnimatedLuaSprite('cup_pea1', 'effect/cuphead/Cupheadshoot', cup_pea_posX, cup_pea_posY)
    addAnimationByPrefix('cup_pea1', 'cup_pea_shot1','Shot01 instance 1', 24, false)

    makeAnimatedLuaSprite('cup_pea2', 'effect/cuphead/Cupheadshoot', cup_pea_posX, cup_pea_posY - 20)
    addAnimationByPrefix('cup_pea2', 'cup_pea_shot2','Shot02 instance 1', 24, false)

    makeAnimatedLuaSprite('cup_pea3', 'effect/cuphead/Cupheadshoot', cup_pea_posX, cup_pea_posY + 20)
    addAnimationByPrefix('cup_pea3', 'cup_pea_shot3','Shot03 instance 1', 24, false)

    makeAnimatedLuaSprite('cup_pea4', 'effect/cuphead/Cupheadshoot', cup_pea_posX, cup_pea_posY + 30)
    addAnimationByPrefix('cup_pea4', 'cup_pea_shot4','Shot01 instance 1', 24, false)

    makeAnimatedLuaSprite('cup_pea5', 'effect/cuphead/Cupheadshoot', cup_pea_posX, cup_pea_posY)
    addAnimationByPrefix('cup_pea5', 'cup_pea_shot5','Shot02 instance 1', 24, false)

    makeAnimatedLuaSprite('cup_pea6', 'effect/cuphead/Cupheadshoot', cup_pea_posX, cup_pea_posY - 30)
    addAnimationByPrefix('cup_pea6', 'cup_pea_shot6','Shot03 instance 1', 24, false)
    if songName == 'devils-gambit' then
        makeAnimatedLuaSprite('nm_cup_pea1', 'effect/cuphead/NMcupheadBull', -500,300)
        addAnimationByPrefix('nm_cup_pea1', 'nm_cup_pea_shot1','Shot01 instance 1', 24, false)
        scaleObject('nm_cup_pea1', 1.5, 1.5)
        setBlendMode('nm_cup_pea1', 'screen')

        makeAnimatedLuaSprite('nm_cup_pea2', 'effect/cuphead/NMcupheadBull', -500,300)
        addAnimationByPrefix('nm_cup_pea2', 'nm_cup_pea_shot2','Shot02 instance 1', 24, false)
        scaleObject('nm_cup_pea2', 1.5, 1.5)
        setBlendMode('nm_cup_pea2', 'screen')

        makeAnimatedLuaSprite('nm_cup_pea3', 'effect/cuphead/NMcupheadBull', -500,300)
        addAnimationByPrefix('nm_cup_pea3', 'nm_cup_pea_shot3','Shot03 instance 1', 24, false)
        scaleObject('nm_cup_pea3', 1.5, 1.5)
        setBlendMode('nm_cup_pea3', 'screen')

        makeAnimatedLuaSprite('nm_cup_pea4', 'effect/cuphead/NMcupheadBull', -500,300)
        addAnimationByPrefix('nm_cup_pea4', 'nm_cup_pea_shot4','Shot04 instance 1', 24, false)
        scaleObject('nm_cup_pea4', 1.5, 1.5)
        setBlendMode('nm_cup_pea4', 'screen')

        makeAnimatedLuaSprite('nm_cup_pea5', 'effect/cuphead/NMcupheadBull', -500,300)
        addAnimationByPrefix('nm_cup_pea5', 'nm_cup_pea_shot5','Shot05 instance 1', 24, false)
        scaleObject('nm_cup_pea5', 1.5, 1.5)
        setBlendMode('nm_cup_pea5', 'screen')
    end

    if downscroll then
        makeAnimatedLuaSprite('cup_card', 'effect/cuphead/Cardcrap', cup_card_posX, cup_card_posY)
        addAnimationByPrefix('cup_card', 'Card Filled','Card Filled instance 1', 24, true)
        addAnimationByPrefix('cup_card', 'Card Used','Card Used instance 1', 24, false)
        addAnimationByPrefix('cup_card', 'PARRY Card Pop out','PARRY Card Pop out  instance 1', 24, false)
        setObjectCamera('cup_card', 'hud')
    end

    if not downscroll then
        makeAnimatedLuaSprite('cup_card', 'effect/cuphead/Cardcrap', cup_card_posX, cup_card_posY + 550)
        addAnimationByPrefix('cup_card', 'Card Filled','Card Filled instance 1', 24, true)
        addAnimationByPrefix('cup_card', 'Card Used','Card Used instance 1', 24, false)
        addAnimationByPrefix('cup_card', 'PARRY Card Pop out','PARRY Card Pop out  instance 1', 24, false)
        setObjectCamera('cup_card', 'hud')
        cup_card_posY = cup_card_posY + 550
    end
end

function parry()
    if not canAttack then
	    addLuaSprite('cup_card', true)
        objectPlayAnimation('cup_card', 'PARRY Card Pop out', false)
        setProperty('cup_card.x', cup_card_posX)
        setProperty('cup_card.y', cup_card_posY)
        canAttack = true
    end
    playSound('cuphead/parry')
end

function onEvent(name, value1, value2)
	if name == 'cup_pea' then
        if value1 == 'true' then
            runTimer('cup_pea_shot', 0.15, 0)
            cup_shooting = true
        end

        if value1 == 'false' then
            cancelTimer('cup_pea_shot')
            cup_pea_anim = 1
            cup_shooting = false
            cup_pea_dmg = 0.05
            cup_pea_num = 0
        end
    end

    if name == 'nm_cup_pea' then
        if value1 == 'true' then
            runTimer('nm_cup_pea_shot', 0.15, 0)
            cup_shooting = true
        end

        if value1 == 'false' then
            cancelTimer('nm_cup_pea_shot')
            cup_pea_anim = 1
            cup_shooting = false
            cup_pea_num = 0
        end
    end

    if name == 'StageChange' then
        if value1 == 'Cup2' then
            DisableDadNotes = false
            DisableBfNotes = false
            cancelTimer('CupheadDodge')
        end
        if value1 == 'San1' then
            cancelTimer('cup_pea_shot')
            cup_pea_anim = 1
            cup_shooting = false
            removeLuaSprite('cup_card', false)
            canAttack = false
            DisableBfNotes = false
            DisableDadNotes = false
        end

        if value1 == 'Guitar' then
            cancelTimer('cup_pea_shot')
            cup_pea_anim = 1
            cup_shooting = false
            removeLuaSprite('cup_card', false)
            canAttack = false
            DisableBfNotes = false
            DisableDadNotes = false
        end
    end
end

cup_pea_pause = false
cup_shooting = false
cup_pea_dmg = 0.05
cup_pea_anim = 1
cup_pea_sound = 0
cup_pea_num = 0

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'cup_pea_shot' then
        if cup_pea_pause == false then
            cup_pea_sound = math.random(0,5);
            playSound('cuphead/pea'..cup_pea_sound)
                if cup_pea_anim == 1 then
                    addLuaSprite('cup_pea1', true);
                    objectPlayAnimation('cup_pea1','cup_pea_shot1', true)
                end

                if cup_pea_anim == 2 then
                    addLuaSprite('cup_pea2', true);
                    objectPlayAnimation('cup_pea2','cup_pea_shot2', true)
                end

                if cup_pea_anim == 3 then
                    addLuaSprite('cup_pea3', true);
                    objectPlayAnimation('cup_pea3','cup_pea_shot3', true)
                end

                if cup_pea_anim == 4 then
                    addLuaSprite('cup_pea4', true);
                    objectPlayAnimation('cup_pea4','cup_pea_shot4', true)
                end

                if cup_pea_anim == 5 then
                    addLuaSprite('cup_pea5', true);
                    objectPlayAnimation('cup_pea5','cup_pea_shot5', true)
                end

                if cup_pea_anim == 6 then
                    addLuaSprite('cup_pea6', true);
                    objectPlayAnimation('cup_pea6','cup_pea_shot6', true)
                end

                if shot_anim == true then
                    triggerEvent('Play Animation', 'shot', 'dad')
		            objectPlayAnimation('Cuphead Pissed','DIE BITCH instance 1', true)
                    objectPlayAnimation('Final_Cuphead','DIE BITCH instance 1', true)
                end

                addLuaSprite('cup_pea0', true);
                objectPlayAnimation('cup_pea0','cup_pea_shot0', true)
                setProperty('health', getProperty('health') - cup_pea_dmg)
                cup_pea_anim = cup_pea_anim + 1
                cup_pea_num = cup_pea_num + 1
                if cup_pea_num > 7 then
                    cup_pea_dmg = 0.1
                end

                if cup_pea_anim > 6 then
                    cup_pea_anim = 1
                end
        end
    end
    if tag == 'nm_cup_pea_shot' then
        if cup_pea_pause == false then
            cup_pea_sound = math.random(0,5);
            playSound('cuphead/pea'..cup_pea_sound)

            if cup_pea_anim == 1 then
                addLuaSprite('nm_cup_pea1', true);
                objectPlayAnimation('nm_cup_pea1','nm_cup_pea_shot1', true)
            end

            if cup_pea_anim == 2 then
                addLuaSprite('nm_cup_pea2', true);
                objectPlayAnimation('nm_cup_pea2','nm_cup_pea_shot2', true)
            end

            if cup_pea_anim == 3 then
                addLuaSprite('nm_cup_pea3', true);
                objectPlayAnimation('nm_cup_pea3','nm_cup_pea_shot3', true)
            end

            if cup_pea_anim == 4 then
                addLuaSprite('nm_cup_pea4', true);
                objectPlayAnimation('nm_cup_pea4','nm_cup_pea_shot4', true)
            end

            if cup_pea_anim == 5 then
                addLuaSprite('nm_cup_pea5', true);
                objectPlayAnimation('nm_cup_pea5','nm_cup_pea_shot5', true)
            end

            if shot_anim == true and getProperty('dad.animation.curAnim.name') ~= 'attack' then
                triggerEvent('Play Animation', 'shot', 'dad')
            end

            setProperty('health', getProperty('health') - 0.1)

            cup_pea_anim = cup_pea_anim + 1

            if cup_pea_anim > 6 then
                cup_pea_anim = 1
            end
        end
    end
        
    if tag == 'CupheadDodge' then
        if dadName == 'Cuphead' or dadName == 'nm_cuphead' then
            characterPlayAnim('dad','dodge',true)
            setProperty('dad.specialAnim',true);
            DisableDadNotes = true
        end
        if dadName == 'sans_serious' then
            characterPlayAnim('dad','dodge',true)
            setProperty('dad.specialAnim',true);
            playSound('sans/dodge', 0.7)
        end

        if dadName == 'cuphead_angry' or dadName == 'FINAL_Cuphead' then
            characterPlayAnim('dad','hurt',true)
            playSound('cuphead/hurt', 0.7)
            setProperty('dad.specialAnim',true);
            DisableDadNotes = true
        end
    end

    if tag == 'cuphead_hurt' then
        if dadName == 'cuphead_angry' or dadName == 'Cuphead' or dadName == 'FINAL_Cuphead' then
            characterPlayAnim('dad','hurt',true)
            setProperty('dad.specialAnim',true);
            DisableDadNotes = true
            setProperty('health', getProperty('health') + 0.5);
            playSound('cuphead/hurt', 0.7)
        elseif dadName == 'sans_serious' then
            characterPlayAnim('dad','dodge',true)
            setProperty('dad.specialAnim',true);
            playSound('sans/dodge', 0.7)
        elseif dadName == 'nm_cuphead' then
            characterPlayAnim('dad','dodge',true)
            setProperty('dad.specialAnim',true);
            DisableDadNotes = true
        else
            triggerEvent('IC play animation', 'Cuphead Pissed', '16')
		    triggerEvent('CharacterPlayAnimation', 'Final_Cuphead', 'Ouch instance')
        end
        if getProperty('health') > 2 then
            setProperty('health', 2)
        end
    end

    if tag == 'cup_pea_resume' then
        cup_pea_pause = false
    end
end

DisableBfNotes = false

function onUpdate()
    if getProperty('dad.animation.curAnim.name') == 'dodge' or getProperty('dad.animation.curAnim.name') == 'attack' then
        shot_anim = false
    else
        shot_anim = true
    end

    if getProperty('cup_card.animation.curAnim.name') == 'PARRY Card Pop out' then
        if getProperty('cup_card.animation.curAnim.finished') then
            setProperty('cup_card.x', cup_card_posX + 6)
            setProperty('cup_card.y', cup_card_posY + 18)
            objectPlayAnimation('cup_card', 'Card Filled', false)
        end
    end

    if getProperty('cup_card.animation.curAnim.name') == 'Card Used' then
        if getProperty('cup_card.animation.curAnim.finished') then
            removeLuaSprite('cup_card', false)
        end
    end
    
    if getProperty('cup_pea0.animation.curAnim.finished') then
        removeLuaSprite('cup_pea0', false)
    end

    if getProperty('cup_pea1.animation.curAnim.finished') then
        removeLuaSprite('cup_pea1', false)
    end

    if getProperty('cup_pea2.animation.curAnim.finished') then
        removeLuaSprite('cup_pea2', false)
    end

    if getProperty('cup_pea3.animation.curAnim.finished') then
        removeLuaSprite('cup_pea3', false)
    end

    if getProperty('cup_pea4.animation.curAnim.finished') then
        removeLuaSprite('cup_pea4', false)
    end

    if getProperty('cup_pea5.animation.curAnim.finished') then
        removeLuaSprite('cup_pea5', false)
    end

    if getProperty('cup_pea6.animation.curAnim.finished') then
        removeLuaSprite('cup_pea6', false)
    end

    if getProperty('nm_cup_pea1.animation.curAnim.finished') then
        removeLuaSprite('nm_cup_pea1', false)
    end

    if getProperty('nm_cup_pea2.animation.curAnim.finished') then
        removeLuaSprite('nm_cup_pea2', false)
    end

    if getProperty('nm_cup_pea3.animation.curAnim.finished') then
        removeLuaSprite('nm_cup_pea3', false)
    end

    if getProperty('nm_cup_pea4.animation.curAnim.finished') then
        removeLuaSprite('nm_cup_pea4', false)
    end

    if getProperty('nm_cup_pea5.animation.curAnim.finished') then
        removeLuaSprite('nm_cup_pea5', false)
    end

    if getProperty('nm_cup_pea6.animation.curAnim.finished') then
        removeLuaSprite('nm_cup_pea6', false)
    end

	if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.SHIFT') then
        if canAttack == true then
            objectPlayAnimation('attack button','Attack Click', false)
            attackCup()
            DisableBfNotes = true
            canAttack = false
        end
    end

    if DisableBfNotes then
        disableNotes(true,true)
		bfAnim = getProperty('boyfriend.animation.curAnim.name')
        if getProperty('boyfriend.animation.curAnim.finished') and bfAnim == 'attack' or getProperty('boyfriend.animation.curAnim.finished') and bfAnim == 'dodge' or  bfAnim ~= 'attack' and bfAnim ~= 'dodge' then
            disableNotes(true,false)
            DisableBfNotes = false
        end
    end

    if DisableDadNotes then
        disableNotes(false,true)
        if getProperty('dad.animation.curAnim.name') == 'hurt' or getProperty('dad.animation.curAnim.name') == 'dodge'  or getProperty('dad.animation.curAnim.name') ~= 'hurt' and getProperty('dad.animation.curAnim.name') ~= 'dodge' then
            if getProperty('dad.animation.curAnim.finished') then
                disableNotes(false,false)
                DisableDadNotes = false
            end
        end
    end
end

function goodNoteHit(id, noteData, noteType, isSustainNote)
    if cup_shooting == true then
        setProperty('health', getProperty('health') - 0.023)
    end

    if noteType == 'parry note' then
        parry()
    end
end

canAttack = false

function attackCup() --script from https://gamebanana.com/mods/382040
    objectPlayAnimation('cup_card', 'Card Used', true)
    DisableBfNotes = true
    disableNotes(true,true)
    characterPlayAnim('boyfriend','attack',true)
    setProperty('boyfriend.specialAnim',true)
    if cup_shooting == false then 
        runTimer('CupheadDodge',0.3)
    end
    if cup_shooting == true then 
        runTimer('cuphead_hurt', 0.3)
        triggerEvent('cup_pea', 'false', '')
        triggerEvent('nm_cup_pea', 'false', '')
        cup_shooting = false
    end
    playSound('Throw'..(math.random(1,3)))
end

function opponentNoteHit(id, noteData, noteType, isSustainNote)
    if dadName == 'Cuphead' or dadName == 'cuphead_angry' or dadName == 'FINAL_Cuphead' or dadName == 'nm_cuphead' then
        cup_pea_pause = true
        runTimer('cup_pea_resume', 0.3)
    end
end

function disableNotes(mustPress,disable)
    for i = 0,getProperty('notes.length')-1 do
        if getPropertyFromGroup('notes', i, 'mustPress') == mustPress then
			setPropertyFromGroup('notes', i, 'noAnimation', disable)
        end
    end
end