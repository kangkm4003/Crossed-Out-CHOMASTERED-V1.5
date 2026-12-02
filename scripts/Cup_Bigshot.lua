canDodge = true
Shoot = false
Dodged = false
CupheadBIGShootDmg = 1


function onGameOver()
    canDodge = true
	Shoot = false
	Dodged = false
end

function onCreate() --original script by https://gamebanana.com/tools/11404
	health = getProperty('health')
	makeAnimatedLuaSprite('Cuphead Hadoken','effect/cuphead/Cuphead Hadoken', -1400, 450)
	addAnimationByPrefix('Cuphead Hadoken','Hadolen instance','Hadolen instance',24, true)
	setObjectOrder('Cuphead Hadoken', 9)
	addLuaSprite('Cuphead Hadoken', true);
	setProperty("Cuphead Hadoken.alpha", 0)
	setBlendMode('Cuphead Hadoken', 'screen')

	makeAnimatedLuaSprite('NM_Cuphead Hadoken','effect/cuphead/NMcupheadAttacks', -1300, 450)
	addAnimationByPrefix('NM_Cuphead Hadoken','DeathBlast','DeathBlast instance',24, true)
	addLuaSprite('NM_Cuphead Hadoken', true);
	setProperty("NM_Cuphead Hadoken.alpha", 0)
	scaleObject('NM_Cuphead Hadoken', 1.2, 1.2)
	setBlendMode('NM_Cuphead Hadoken', 'screen')

	makeAnimatedLuaSprite('Chara dodge2','effect/sans/Cardodge', 100, 640)
	addAnimationByPrefix('Chara dodge2','Dodge instance','Dodge instance',24, false)

	if downscroll then
		makeAnimatedLuaSprite('gay','effect/cuphead/gay', 700, 0)
		addAnimationByPrefix('gay','YTJT instance','YTJT instance',24, false)
		setObjectCamera('gay', 'camHUD');
	end
	if not downscroll then
		makeAnimatedLuaSprite('mozo','effect/cuphead/mozo', 700, 470)
		addAnimationByPrefix('mozo','YTJT instance','YTJT instance',24, false)
		setObjectCamera('mozo', 'camHUD');
	end
end

function onEvent(name, value1,value2)
	if name == "Cup_Shoot" then
	    triggerEvent('Play Animation', 'attack', 'dad');
		if downscroll then
			addLuaSprite('gay', true);
			objectPlayAnimation('gay','YTJT instance',true)
			runTimer('gay', 1)
		end
		if not downscroll then
			addLuaSprite('mozo', true);
			objectPlayAnimation('mozo','YTJT instance',true)
			runTimer('gay', 1)
		end
		triggerEvent('IC play animation', 'Cuphead Pissed', '14')
		playSound('cuphead/pre_shoot', 1)
		playSound('cuphead/fuckyoumoro', 1)
		runTimer('preattack', 0.5)
		runTimer('hit', 0.8)
		Shoot = true
	end

	if name == "NM_Cup_Shoot" then
		triggerEvent('Play Animation', 'attack', 'dad');
		setProperty('dad.specialAnim',true)
		DisableDadNotes = true
		playSound('cuphead/pre_shoot', 1)
		runTimer('nm_preattack', 0.3)
		runTimer('nm_hit', 0.6)
		Shoot = true
	end

	if name == "StageChange" then
		if Value1 == "San1" then
			setObjectOrder('Cuphead Hadoken', 7)
		end
	end
end

function  onUpdate()
	debugPrint(getProperty("Chara dodge2.alpha"))
	if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.SPACE') and canDodge == true and Shoot == true then
		objectPlayAnimation('dodge button','Dodge Click', false)
	    playSound('scrollMenu', 0.5)
		canDodge = false	
		Dodged = true
	end

	if botPlay == true then
	    canDodge = false	
		Dodged = true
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
        if getProperty('dad.animation.curAnim.name') == 'attack' or getProperty('dad.animation.curAnim.name') ~= 'attack' then
            if getProperty('dad.animation.curAnim.finished') then
                disableNotes(false,false)
                DisableDadNotes = false
            end
        end
    end
end 

function onTweenCompleted(tag)
	if tag == "go to BF" then
		setProperty('Cuphead Hadoken.alpha', 0)
		setProperty('Cuphead Hadoken.x', -1400)
	end

	if tag == "go to BF_nm" then
		setProperty('NM_Cuphead Hadoken.alpha', 0)
		setProperty('NM_Cuphead Hadoken.x', -1300)
	end
end

function onTimerCompleted(tag)

	if tag == "preattack" then
	    setProperty('Cuphead Hadoken.alpha', 0.85)
		doTweenX("go to BF", "Cuphead Hadoken", 1000, 1, 'linear')
	end

	if tag == "nm_preattack" then
	    setProperty('NM_Cuphead Hadoken.alpha', 0.85)
		doTweenX("go to BF_nm", "NM_Cuphead Hadoken", 1500, 1.5, 'linear')
	end

	if tag == "gay" then
	    removeLuaSprite('gay', false)
		removeLuaSprite('mozo', false)
	end

	if tag == "hit" and Dodged == true then
		playSound('cuphead/dodge')
		runTimer('dodge end', 0.8)

		if boyfriendName == 'bf_cuphead_2' or boyfriendName == 'bf_cuphead_1' then
			DisableBfNotes = true
			disableNotes(true,true)
			characterPlayAnim('boyfriend','dodge',true)
			setProperty('boyfriend.specialAnim',true)
		end

        if boyfriendName == 'chara' then
			setProperty("Chara dodge2.alpha", 1)
			addLuaSprite('Chara dodge2', false);
			objectPlayAnimation('Chara dodge2','Dodge instance', false);
			setProperty("boyfriend.alpha", 0)
		end
	end
	if tag == 'nm_hit' and Dodged == true then
		playSound('cuphead/dodge')
		DisableBfNotes = true
		disableNotes(true,true)
		characterPlayAnim('boyfriend','dodge',true)
		setProperty('boyfriend.specialAnim',true)
		Shoot = false
		runTimer('dodge end', 0.6)
	end
	if tag == 'nm_hit' and Dodged == false then
		setProperty('health', 0);
		playSound('cuphead/hurt')
		DisableBfNotes = true
		disableNotes(true,true)
		characterPlayAnim('boyfriend','hurt',true)
		addMisses(1)
		Shoot = false
		runTimer('dodge end', 0.3)
	end
	if tag == "dodge end" then
	    setProperty("boyfriend.alpha", 1)
		setProperty("Chara dodge2.alpha", 0)
		setProperty("Chara hurt.alpha", 0)
	    Shoot = false
		Dodged = false
		canDodge = true
	end

	if tag == "hit" and Dodged == false then
		setProperty('health', getProperty('health') - CupheadBIGShootDmg);
		playSound('cuphead/hurt')
		triggerEvent('Screen Shake', '1', '0.005');
		runTimer('dodge end', 0.8)
		addMisses(1)

		if boyfriendName == 'bf_cuphead_2' or boyfriendName == 'bf_cuphead_1' then
			DisableBfNotes = true
		    characterPlayAnim('boyfriend','hurt',true)
			setProperty('boyfriend.specialAnim',true)
			disableNotes(true,true)
		end

		if boyfriendName == 'chara' then
		    setProperty("Chara hurt.alpha", 1)
			addLuaSprite('Chara hurt', false);
	    	objectPlayAnimation('Chara hurt','OuchBonesinmyAss', false);
	    	setProperty("boyfriend.alpha", 0)
	    end
	end
end

function disableNotes(mustPress,disable)
    for i = 0,getProperty('notes.length')-1 do
        if getPropertyFromGroup('notes', i, 'mustPress') == mustPress then
			setPropertyFromGroup('notes', i, 'noAnimation', disable)
        end
    end
end