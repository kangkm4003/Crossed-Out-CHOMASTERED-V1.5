ShotSoundRandomStuff = 0
CupheadShootDmg = 0.1
cupheadShootMaxHealthLeft = 0.25

cup_chaser_anim = 0
cup_chaser_posX = -380
cup_chaser_posY = 600

function onCreate()

	for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'CupNote_Shoot' then

            setPropertyFromGroup('unspawnNotes', i, 'texture', 'noteSkins/NOTE_cup')

			setPropertyFromGroup('unspawnNotes', i, 'rgbShader.enabled', false)
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)
        end
    end

	makeAnimatedLuaSprite('cup_chaser0', 'effect/cuphead/GreenShit', cup_chaser_posX, cup_chaser_posY)
    addAnimationByPrefix('cup_chaser0', 'cup_chaser_shot0','GreenShit01 instance 1', 24, false)
	setBlendMode('cup_chaser0', 'screen')
	setProperty('cup_chaser0.alpha', 0.85)

    makeAnimatedLuaSprite('cup_chaser1', 'effect/cuphead/GreenShit', cup_chaser_posX, cup_chaser_posY)
    addAnimationByPrefix('cup_chaser1', 'cup_chaser_shot1','GreenShit02 instance 1', 24, false)
	setBlendMode('cup_chaser1', 'screen')
	setProperty('cup_chaser1.alpha', 0.85)

    makeAnimatedLuaSprite('cup_chaser2', 'effect/cuphead/GreenShit', cup_chaser_posX, cup_chaser_posY)
    addAnimationByPrefix('cup_chaser2', 'cup_chaser_shot2','Greenshit03 instance 1', 24, false)
	setBlendMode('cup_chaser2', 'screen')
	setProperty('cup_chaser2.alpha', 0.85)

    makeAnimatedLuaSprite('cup_chaser3', 'effect/cuphead/GreenShit', cup_chaser_posX, cup_chaser_posY)
    addAnimationByPrefix('cup_chaser3', 'cup_chaser_shot3','GreenShit01 instance 1', 24, false)
	setBlendMode('cup_chaser3', 'screen')
	setProperty('cup_chaser3.alpha', 0.85)

    makeAnimatedLuaSprite('cup_chaser4', 'effect/cuphead/GreenShit', cup_chaser_posX, cup_chaser_posY)
    addAnimationByPrefix('cup_chaser4', 'cup_chaser_shot4','GreenShit02 instance 1', 24, false)
	setBlendMode('cup_chaser4', 'screen')
	setProperty('cup_chaser4.alpha', 0.85)

    makeAnimatedLuaSprite('cup_chaser5', 'effect/cuphead/GreenShit', cup_chaser_posX, cup_chaser_posY)
    addAnimationByPrefix('cup_chaser5', 'cup_chaser_shot5','Greenshit03 instance 1', 24, false)
	setBlendMode('cup_chaser5', 'screen')
	setProperty('cup_chaser5.alpha', 0.85)

	makeAnimatedLuaSprite('cup_chaser6', 'effect/cuphead/GreenShit', cup_chaser_posX, cup_chaser_posY)
    addAnimationByPrefix('cup_chaser6', 'cup_chaser_shot6','GreenShit01 instance 1', 24, false)
	setBlendMode('cup_chaser6', 'screen')
	setProperty('cup_chaser6.alpha', 0.85)

    makeAnimatedLuaSprite('cup_chaser7', 'effect/cuphead/GreenShit', cup_chaser_posX, cup_chaser_posY)
    addAnimationByPrefix('cup_chaser7', 'cup_chaser_shot7','GreenShit02 instance 1', 24, false)
	setBlendMode('cup_chaser7', 'screen')
	setProperty('cup_chaser7.alpha', 0.85)

    makeAnimatedLuaSprite('cup_chaser8', 'effect/cuphead/GreenShit', cup_chaser_posX, cup_chaser_posY)
    addAnimationByPrefix('cup_chaser8', 'cup_chaser_shot8','Greenshit03 instance 1', 24, false)
	setBlendMode('cup_chaser8', 'screen')
	setProperty('cup_chaser8.alpha', 0.85)
end

afterhealth = 0

function opponentNoteHit(id, noteData, noteType, isSustainNote)
	if noteType == 'CupNote_Shoot' or noteType == 'Cuphead sings-alt' or noteType == 'Cuphead and Sans sings-alt' or noteType == 'Final_Cuphead_sings-alt' then
		if not isSustainNote then
			ShotSoundRandomStuff = math.random(0, 4);
			playSound('cuphead/chaser'..ShotSoundRandomStuff)
		end

		if (dadName == 'cuphead_angry') then
			if noteData == 0 then
				if getProperty('dad.animation.curAnim.name') ~= 'hurt' then
					characterPlayAnim('dad', 'singLEFT-alt', true)
				end
				cup_chaser_posX = -510;
				cup_chaser_posY = 570;
				if getProperty('cup_chaser0.animation.curAnim.finished') then
					setProperty('cup_chaser0.x', cup_chaser_posX)
					setProperty('cup_chaser0.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser1.animation.curAnim.finished') then
					setProperty('cup_chaser1.x', cup_chaser_posX)
					setProperty('cup_chaser1.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser2.animation.curAnim.finished') then
					setProperty('cup_chaser2.x', cup_chaser_posX)
					setProperty('cup_chaser2.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser3.animation.curAnim.finished') then
					setProperty('cup_chaser3.x', cup_chaser_posX)
					setProperty('cup_chaser3.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser4.animation.curAnim.finished') then
					setProperty('cup_chaser4.x', cup_chaser_posX)
					setProperty('cup_chaser4.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser5.animation.curAnim.finished') then
					setProperty('cup_chaser5.x', cup_chaser_posX)
					setProperty('cup_chaser5.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser6.animation.curAnim.finished') then
					setProperty('cup_chaser6.x', cup_chaser_posX)
					setProperty('cup_chaser6.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser7.animation.curAnim.finished') then
					setProperty('cup_chaser7.x', cup_chaser_posX)
					setProperty('cup_chaser7.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser8.animation.curAnim.finished') then
					setProperty('cup_chaser8.x', cup_chaser_posX)
					setProperty('cup_chaser8.y', cup_chaser_posY)
				end
			elseif noteData == 1 then
				if getProperty('dad.animation.curAnim.name') ~= 'hurt' then
					characterPlayAnim('dad', 'singDOWN-alt', true)
				end
				cup_chaser_posX = -390;
				cup_chaser_posY = 590;
				if getProperty('cup_chaser0.animation.curAnim.finished') then
					setProperty('cup_chaser0.x', cup_chaser_posX)
					setProperty('cup_chaser0.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser1.animation.curAnim.finished') then
					setProperty('cup_chaser1.x', cup_chaser_posX)
					setProperty('cup_chaser1.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser2.animation.curAnim.finished') then
					setProperty('cup_chaser2.x', cup_chaser_posX)
					setProperty('cup_chaser2.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser3.animation.curAnim.finished') then
					setProperty('cup_chaser3.x', cup_chaser_posX)
					setProperty('cup_chaser3.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser4.animation.curAnim.finished') then
					setProperty('cup_chaser4.x', cup_chaser_posX)
					setProperty('cup_chaser4.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser5.animation.curAnim.finished') then
					setProperty('cup_chaser5.x', cup_chaser_posX)
					setProperty('cup_chaser5.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser6.animation.curAnim.finished') then
					setProperty('cup_chaser6.x', cup_chaser_posX)
					setProperty('cup_chaser6.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser7.animation.curAnim.finished') then
					setProperty('cup_chaser7.x', cup_chaser_posX)
					setProperty('cup_chaser7.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser8.animation.curAnim.finished') then
					setProperty('cup_chaser8.x', cup_chaser_posX)
					setProperty('cup_chaser8.y', cup_chaser_posY)
				end
			elseif noteData == 2 then
				if getProperty('dad.animation.curAnim.name') ~= 'hurt' then
					characterPlayAnim('dad', 'singUP-alt', true)
				end
				cup_chaser_posX = -460;
				cup_chaser_posY = 570;
				if getProperty('cup_chaser0.animation.curAnim.finished') then
					setProperty('cup_chaser0.x', cup_chaser_posX)
					setProperty('cup_chaser0.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser1.animation.curAnim.finished') then
					setProperty('cup_chaser1.x', cup_chaser_posX)
					setProperty('cup_chaser1.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser2.animation.curAnim.finished') then
					setProperty('cup_chaser2.x', cup_chaser_posX)
					setProperty('cup_chaser2.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser3.animation.curAnim.finished') then
					setProperty('cup_chaser3.x', cup_chaser_posX)
					setProperty('cup_chaser3.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser4.animation.curAnim.finished') then
					setProperty('cup_chaser4.x', cup_chaser_posX)
					setProperty('cup_chaser4.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser5.animation.curAnim.finished') then
					setProperty('cup_chaser5.x', cup_chaser_posX)
					setProperty('cup_chaser5.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser6.animation.curAnim.finished') then
					setProperty('cup_chaser6.x', cup_chaser_posX)
					setProperty('cup_chaser6.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser7.animation.curAnim.finished') then
					setProperty('cup_chaser7.x', cup_chaser_posX)
					setProperty('cup_chaser7.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser8.animation.curAnim.finished') then
					setProperty('cup_chaser8.x', cup_chaser_posX)
					setProperty('cup_chaser8.y', cup_chaser_posY)
				end
			elseif noteData == 3 then
				if getProperty('dad.animation.curAnim.name') ~= 'hurt' then
					characterPlayAnim('dad', 'singRIGHT-alt', true)
				end
				cup_chaser_posX = -380;
				cup_chaser_posY = 600;
				if getProperty('cup_chaser0.animation.curAnim.finished') then
					setProperty('cup_chaser0.x', cup_chaser_posX)
					setProperty('cup_chaser0.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser1.animation.curAnim.finished') then
					setProperty('cup_chaser1.x', cup_chaser_posX)
					setProperty('cup_chaser1.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser2.animation.curAnim.finished') then
					setProperty('cup_chaser2.x', cup_chaser_posX)
					setProperty('cup_chaser2.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser3.animation.curAnim.finished') then
					setProperty('cup_chaser3.x', cup_chaser_posX)
					setProperty('cup_chaser3.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser4.animation.curAnim.finished') then
					setProperty('cup_chaser4.x', cup_chaser_posX)
					setProperty('cup_chaser4.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser5.animation.curAnim.finished') then
					setProperty('cup_chaser5.x', cup_chaser_posX)
					setProperty('cup_chaser5.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser6.animation.curAnim.finished') then
					setProperty('cup_chaser6.x', cup_chaser_posX)
					setProperty('cup_chaser6.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser7.animation.curAnim.finished') then
					setProperty('cup_chaser7.x', cup_chaser_posX)
					setProperty('cup_chaser7.y', cup_chaser_posY)
				end

				if getProperty('cup_chaser8.animation.curAnim.finished') then
					setProperty('cup_chaser8.x', cup_chaser_posX)
					setProperty('cup_chaser8.y', cup_chaser_posY)
				end
			end
		end

		if cup_chaser_sans == true then
			setObjectOrder('cup_chaser0', 5)
			setObjectOrder('cup_chaser1', 5)
			setObjectOrder('cup_chaser2', 5)
			setObjectOrder('cup_chaser3', 5)
			setObjectOrder('cup_chaser4', 5)
			setObjectOrder('cup_chaser5', 5)
			setObjectOrder('cup_chaser6', 5)
			setObjectOrder('cup_chaser7', 5)
			setObjectOrder('cup_chaser8', 5)
		end

		if cup_chaser_FINAL == true then
			setObjectOrder('cup_chaser0', 100)
			setObjectOrder('cup_chaser1', 100)
			setObjectOrder('cup_chaser2', 100)
			setObjectOrder('cup_chaser3', 100)
			setObjectOrder('cup_chaser4', 100)
			setObjectOrder('cup_chaser5', 100)
			setObjectOrder('cup_chaser6', 100)
			setObjectOrder('cup_chaser7', 100)
			setObjectOrder('cup_chaser8', 100)
		end

		if cup_chaser_anim == 0 then
			addLuaSprite('cup_chaser0', true);
			objectPlayAnimation('cup_chaser0','cup_chaser_shot0', true)
		end

		if cup_chaser_anim == 1 then
			addLuaSprite('cup_chaser1', true);
			objectPlayAnimation('cup_chaser1','cup_chaser_shot1', true)
		end

		if cup_chaser_anim == 2 then
			addLuaSprite('cup_chaser2', true);
			objectPlayAnimation('cup_chaser2','cup_chaser_shot2', true)
		end

		if cup_chaser_anim == 3 then
			addLuaSprite('cup_chaser3', true);
			objectPlayAnimation('cup_chaser3','cup_chaser_shot3', true)
		end

		if cup_chaser_anim == 4 then
			addLuaSprite('cup_chaser4', true);
			objectPlayAnimation('cup_chaser4','cup_chaser_shot4', true)
		end

		if cup_chaser_anim == 5 then
			addLuaSprite('cup_chaser5', true);
			objectPlayAnimation('cup_chaser5','cup_chaser_shot5', true)
		end

		if cup_chaser_anim == 6 then
			addLuaSprite('cup_chaser6', true);
			objectPlayAnimation('cup_chaser6','cup_chaser_shot6', true)
		end

		if cup_chaser_anim == 7 then
			addLuaSprite('cup_chaser7', true);
			objectPlayAnimation('cup_chaser7','cup_chaser_shot7', true)
		end

		if cup_chaser_anim == 8 then
			addLuaSprite('cup_chaser8', true);
			objectPlayAnimation('cup_chaser8','cup_chaser_shot8', true)
		end
		cup_chaser_anim = cup_chaser_anim + 1
		if cup_chaser_anim > 8 then
            cup_chaser_anim = 0
        end

		afterhealth = getProperty('health') - CupheadShootDmg
		if not isSustainNote then
			if (getProperty('health') > 1) then
			   CupheadShootDmg = 0.05

			elseif (getProperty('health') > 0.5) then
			    CupheadShootDmg = 0.025
			elseif (getProperty('health') > 0.25) then
			    CupheadShootDmg = 0
			end
		
			setProperty('health', afterhealth)
		end
	end
end


function onUpdate()
	if getProperty('cup_chaser0.animation.curAnim.finished') then
        removeLuaSprite('cup_chaser0', false)
    end

    if getProperty('cup_chaser1.animation.curAnim.finished') then
        removeLuaSprite('cup_chaser1', false)
    end

    if getProperty('cup_chaser2.animation.curAnim.finished') then
        removeLuaSprite('cup_chaser2', false)
    end

    if getProperty('cup_chaser3.animation.curAnim.finished') then
        removeLuaSprite('cup_chaser3', false)
    end

    if getProperty('cup_chaser4.animation.curAnim.finished') then
        removeLuaSprite('cup_chaser4', false)
    end

    if getProperty('cup_chaser5.animation.curAnim.finished') then
        removeLuaSprite('cup_chaser5', false)
    end

	if getProperty('cup_chaser6.animation.curAnim.finished') then
        removeLuaSprite('cup_chaser6', false)
    end

	if getProperty('cup_chaser7.animation.curAnim.finished') then
        removeLuaSprite('cup_chaser7', false)
    end

	if getProperty('cup_chaser8.animation.curAnim.finished') then
        removeLuaSprite('cup_chaser8', false)
    end
end

function onEvent(name, value1, value2)
	if name == 'StageChange' then
		if value1 == 'San4' then
			cup_chaser_sans = true
		end

		if value1 == 'FINAL_Cup' then
			cup_chaser_FINAL = true
			cup_chaser_sans = false
		end
	end
end