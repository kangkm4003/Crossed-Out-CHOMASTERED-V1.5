function onEvent(name, value1, value2)
	if name == 'bendy health' then
		if value1 == 'true' then
			bendy_run = true
		end

		if value1 == 'false' then
			bendy_run = false
			bendyfarstage = -1000
			doTweenX('bendyfar', 'dad', -1000, 2, 'QuartOut')
			triggerEvent('Alt Idle Animation', 'bf', '')
		end
	end

	if name == 'StageChange' then
		if value1 == 'Ben1' then
			bendydark = true
		end
		if value1 == 'Ben1.5' then
			triggerEvent('Change Character', 'bf', 'bf_bendy_2');
			detectCharacter()
			bendyhealthdrain = true
		end

		if value1 == 'Ben2' then
			triggerEvent('Change Character', 'dad', 'bendy_run');
			detectCharacter()
		end

		if value1 == 'Ben3' then
			triggerEvent('Change Character', 'dad', 'bendy_run_dark');
			setProperty("dad.x", bendyfarstage)
			healthdrain = 0.08
		end

		if value1 == 'FINAL_Cup' then
			triggerEvent('Change Character', 'dad', 'FINAL_Cuphead');
			triggerEvent('Change Character', 'bf', 'bf_cuphead_1');
			detectCharacter()
			bendyhealthdrain = false
			bendydark = false
		end
	end
end

local BfFrames = 0
local DadFrames = 0
local EnableDadBendyFrames = false
local EnableBFBendyFrames = false
local BfMaxFrames = 10
local DadMaxFrames = 10

local frameRate = 0

bendydark = 0

healthdrain = 0.05;
backhealthdrain = healthdrain
leasthealth = 0.5

function onUpdate(elasped)
	if bendy_run == true then
	health = getProperty('health')
		if (health > 1.5) then
			bendyfarstage = -1300
			doTweenX('bendyfar', 'dad', -1300, 1, 'QuartOut')

		elseif (health > 1.25) then
			bendyfarstage = -1225
			doTweenX('bendyfar', 'dad', -1225, 1, 'QuartOut')

		elseif (health > 1) then
			bendyfarstage = -1150
			triggerEvent('Camera_Zoom', '0.5', '1')
			triggerEvent('Alt Idle Animation', 'bf', '')
			doTweenX('bendyfar', 'dad', -1150, 1, 'QuartOut')

		elseif (health > 0.75) then
			bendyfarstage = -1075
			triggerEvent('Camera_Zoom', '0.55', '1')
			triggerEvent('Alt Idle Animation', 'bf', '-alt')
			doTweenX('bendyfar', 'dad', -1075, 1, 'QuartOut')

		elseif (health > 0.5) then
			bendyfarstage = -900
			triggerEvent('Camera_Zoom', '0.6', '1')
			triggerEvent('Alt Idle Animation', 'bf', '-alt')
			doTweenX('bendyfar', 'dad', -900, 1, 'QuartOut')

		elseif (health > 0.25) then
			bendyfarstage = -825
			triggerEvent('Camera_Zoom', '0.65', '1')
			triggerEvent('Alt Idle Animation', 'bf', '-alt')
			doTweenX('bendyfar', 'dad', -825, 1, 'QuartOut')
		end
	end

    frameRate = frameRate + elasped
    if frameRate >= 1/120 then
        frameRate = 0
        if (EnableBFBendyFrames == true) then --bendy run animation script by https://gamebanana.com/mods/382040
            BfFrames = (BfFrames + 0.4)%BfMaxFrames
            setProperty('boyfriend.animation.curAnim.curFrame',BfFrames)
            setProperty('boyfriend.animation.curAnim.frameRate',0)
            if (getProperty('boyfriend.animation.curAnim.name') ~= 'idle-alt') then
                BfMaxFrames = 12
            else
                BfMaxFrames = 10
            end
        end

        if (EnableDadBendyFrames == true) then
            DadFrames = (DadFrames + 0.4)%DadMaxFrames
            setProperty('dad.animation.curAnim.curFrame',DadFrames)
            setProperty('dad.animation.curAnim.frameRate',0)
        end
    end

	if bendyhealthdrain == true then
		if (health < leasthealth) then
			healthdrain = 0
			setProperty('health', leasthealth)
		end

		if (health > leasthealth) then
			healthdrain = backhealthdrain
		end
	end
end

healthvalue = 0

function opponentNoteHit(id, direction, noteType, isSustainNote)
	healthvalue = getProperty('health') - healthdrain
	if bendyhealthdrain == true or noteType == 'Final_Bendy_sings' then
		if (healthvalue < leasthealth) then
			healthvalue = leasthealth
		end

		if (isSustainNote == false) then
			setProperty('health', healthvalue)
		end
	end

	if EnableDadBendyFrames == true then
        setProperty('dad.animation.curAnim.curFrame',DadFrames)
    end
end

function detectCharacter()
    EnableBFBendyFrames = false
    EnableDadBendyFrames = false
    if boyfriendName == 'bf_bendy_2' or boyfriendName == 'bf_bendy_3' then
        EnableBFBendyFrames = true
    end

    if dadName == 'bendy_run' or dadName == 'bendy_run_dark' then
        EnableDadBendyFrames = true
    end
end

function onGameOver()
    EnableBFBendyFrames = false
    EnableDadBendyFrames = false
end

function goodNoteHit(id, direction, noteType, isSustainNote)
    if EnableBFBendyFrames == true then
        setProperty('boyfriend.animation.curAnim.curFrame',BfFrames)
    end
	if bendyhealthdrain == true then
		if isSustainNote == true then
			setProperty('health', getProperty('health') + 0.015)
		else
			setProperty('health', getProperty('health') + 0.03)
		end
	end
end

function onCreate()
	makeLuaSprite('bendydark', 'effect/Dark', 0, 0);
	health = getProperty('health')

	if songName ~= 'crossed-out' then
        close(true)
    end
end
