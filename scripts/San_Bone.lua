function onCreate()
	if songName == 'crossed-out' then
		makeAnimatedLuaSprite('DodgeMechs','effect/sans/DodgeMechs', -100, 500)
		addAnimationByPrefix('DodgeMechs','Alarm instance','Alarm instance',24, true)
		addAnimationByPrefix('DodgeMechs','Bones boi instance','Bones boi instance',24, false)

		makeAnimatedLuaSprite('bf dodge','effect/sans/DodgeMechs', 100, 600)
		addAnimationByPrefix('bf dodge','Dodge instance','Dodge instance',24, false)

		makeAnimatedLuaSprite('DodgeMechs_ut','effect/sans/UTDodgeMechs', -1000, 1050)
		addAnimationByPrefix('DodgeMechs_ut','Alarm instance','Alarm instance',24, true)
		addAnimationByPrefix('DodgeMechs_ut','Bones boi instance','Bones boi instance',24, false)

		makeAnimatedLuaSprite('Cardodge','effect/sans/Cardodge', -100, 500)
		addAnimationByPrefix('Cardodge','Alarm instance','Alarm instance',24, true)
		addAnimationByPrefix('Cardodge','Bones boi instance','Bones boi instance',24, false)

		makeAnimatedLuaSprite('Chara dodge','effect/sans/Cardodge', 100, 640)
		addAnimationByPrefix('Chara dodge','Dodge instance','Dodge instance',24, false)

		makeAnimatedLuaSprite('Chara hurt','characters/BoyFriend_CRshader', 100, 600)
		addAnimationByPrefix('Chara hurt','OuchBonesinmyAss','OuchBonesinmyAss instance',24, false)

	end
	if songName == 'final-time' then
		makeAnimatedLuaSprite('Sans_Shit_NM','effect/sans/Sans_Shit_NM', -100, 500)
		addAnimationByPrefix('Sans_Shit_NM','AlarmBlue','AlarmBlue instance',24, true)
		addAnimationByPrefix('Sans_Shit_NM','AlarmOrange','AlarmOrange instance',24, true)
		addAnimationByPrefix('Sans_Shit_NM','Bones Orange','Bones Orange instance',24, false)
		addAnimationByPrefix('Sans_Shit_NM','Bones boi','Bones boi instance',24, false)
		setProperty('Sans_Shit_NM.alpha', 1)
		setBlendMode('Sans_Shit_NM', 'add')

		makeAnimatedLuaSprite('nm bf dodge','characters/nightmare/BF-BS-shader', 150, 600)
		addAnimationByPrefix('nm bf dodge','Dodge','boyfriend dodge instance',24, false)
	end
	if songName == 'devils-gambit' then
		close(false)
	end
end
NM_Bones = false
Bones = false
Dodge = false
canDodge = true
Bones_beat = 8

function onEvent(name, value1, value2)
	if name == 'San_Bone' then
		playSound('sans/notice', 1)
		Bones = true
		Bones_beat = 8
		if boyfriendName == 'bf_sans_1' then
			addLuaSprite('DodgeMechs', true);
			objectPlayAnimation('DodgeMechs', 'Alarm instance', true)
		end

		if boyfriendName == 'chara_ut' or boyfriendName == 'bf_cuphead_1' then
			addLuaSprite('DodgeMechs_ut', true);
			objectPlayAnimation('DodgeMechs_ut', 'Alarm instance', true)
		end

		if boyfriendName == 'chara' then
			addLuaSprite('Cardodge', true);
			objectPlayAnimation('Cardodge', 'Alarm instance', true)
		end
	end

	if name == 'San_Bone_NM' then
		playSound('sans/notice', 1)
		NM_Bones = true
		Bones_beat = 10
		math.randomseed(os.time(t)) --this function will change seed
		Bones_random = math.random(1,2)
		cancelTimer('Bone_end')
		removeLuaSprite('nm bf dodge', false)
		setProperty('boyfriend.alpha', 1)
		if Bones_random == 1 then
			addLuaSprite('Sans_Shit_NM', true);
			objectPlayAnimation('Sans_Shit_NM', 'AlarmBlue', true)
		end
		if Bones_random == 2 then
			addLuaSprite('Sans_Shit_NM', true);
			objectPlayAnimation('Sans_Shit_NM', 'AlarmOrange', true)
		end
	end

	if name == 'StageChange' then
		if value1 == 'FINAL_Cup' then
			setProperty('DodgeMechs_ut.x', 0)
			setProperty('DodgeMechs_ut.y', 500)
		end
	end
end

function onStepHit()
	if Bones == true then
		if Bones_beat == 0 and Dodge == false then
			setProperty('health', getProperty('health') - 1)
		end

		if boyfriendName == 'bf_sans_1' then
			if Bones_beat == 0 and Dodge == true then
				objectPlayAnimation('DodgeMechs', 'Bones boi instance', true)
				playSound('sans/sansattack', 0.7)
				setProperty('boyfriend.alpha', 0)
				addLuaSprite('bf dodge', true);
				objectPlayAnimation('bf dodge', 'Dodge instance', true)
				runTimer('Bone_end', 0.8)
				Bones = false
				Dodge = false
				canDodge = true
			elseif Bones_beat == 0 and Dodge == false then
				setObjectOrder('DodgeMechs', 6)
				objectPlayAnimation('DodgeMechs', 'Bones boi instance', true)
				characterPlayAnim('boyfriend', 'hurt', true)
				setProperty('boyfriend.specialAnim',true)
				playSound('sans/sansattack', 0.7)
				playSound('sans/utDie', 0.7)
				DisableBfNotes = true
				runTimer('Bone_end', 0.8)
				Bones = false
				canDodge = true
			end
		end

		if boyfriendName == 'chara_ut' then
			if Bones_beat == 0 and Dodge == true then
				setObjectOrder('DodgeMechs_ut', 6)
				objectPlayAnimation('DodgeMechs_ut', 'Bones boi instance', true)
				characterPlayAnim('boyfriend', 'dodge', true)
				setProperty('boyfriend.specialAnim',true)
				DisableBfNotes = true
				playSound('sans/sansattack', 0.7)
				runTimer('Bone_end', 0.8)
				Bones = false
				Dodge = false
				canDodge = true
			elseif Bones_beat == 0 and Dodge == false then
				setObjectOrder('DodgeMechs_ut', 6)
				objectPlayAnimation('DodgeMechs_ut', 'Bones boi instance', true)
				characterPlayAnim('boyfriend', 'hurt', true)
				setProperty('boyfriend.specialAnim',true)
				playSound('sans/sansattack', 0.7)
				playSound('sans/utDie', 0.7)
				DisableBfNotes = true
				runTimer('Bone_end', 0.8)
				Bones = false
				Dodge = false
				canDodge = true
			end
		end

		if boyfriendName == 'chara' then
			if Bones_beat == 0 and Dodge == true then
				objectPlayAnimation('Cardodge', 'Bones boi instance', true)
				playSound('sans/sansattack', 0.7)
				setProperty('boyfriend.alpha', 0)
				setProperty('Chara dodge.alpha', 1)
				addLuaSprite('Chara dodge', true)
				objectPlayAnimation('Chara dodge', 'Dodge instance', true)
				runTimer('Bone_end', 0.85)
				Bones = false
				Dodge = false
				canDodge = true
			elseif Bones_beat == 0 and Dodge == false then
				objectPlayAnimation('Cardodge', 'Bones boi instance', true)
				playSound('sans/sansattack', 0.7)
				playSound('sans/utDie', 0.7)
				setProperty('Chara hurt.alpha', 1)
				addLuaSprite('Chara hurt', true);
				objectPlayAnimation('Chara hurt', 'OuchBonesinmyAss', true)
				setProperty('boyfriend.alpha', 0)
				runTimer('Bone_end', 0.85)
				Bones = false
				Dodge = false
				canDodge = true
			end
		end	
		
		if boyfriendName == 'bf_cuphead_1' then
			if Bones_beat == 0 and Dodge == true then
				setObjectOrder('DodgeMechs_ut', 6)
				objectPlayAnimation('DodgeMechs_ut', 'Bones boi instance', true)
				characterPlayAnim('boyfriend', 'dodge', true)
				setProperty('boyfriend.specialAnim',true)
				disableNotes(true,true)
				DisableBfNotes = true
				playSound('sans/sansattack', 0.7)
				runTimer('Bone_end', 0.8)
				Bones = false
				Dodge = false
				canDodge = true
			elseif Bones_beat == 0 and Dodge == false then
				setObjectOrder('DodgeMechs_ut', 6)
				objectPlayAnimation('DodgeMechs_ut', 'Bones boi instance', true)
				characterPlayAnim('boyfriend', 'hurt', true)
				setProperty('boyfriend.specialAnim',true)
				playSound('sans/sansattack', 0.7)
				playSound('sans/utDie', 0.7)
				DisableBfNotes = true
				runTimer('Bone_end', 0.8)
				Bones = false
				Dodge = false
				canDodge = true
			end
		end
	end
	if Bones_beat >= 0 then
		Bones_beat = Bones_beat - 1
	end
	if NM_Bones == true then
		if Bones_beat == 0 and Bones_random == 1 and Dodge == true then
			setProperty('health', 0)
			objectPlayAnimation('Sans_Shit_NM', 'Bones boi', false)
			playSound('sans/sansattack', 0.7)
			playSound('sans/utDie', 0.7)
			runTimer('Bone_end', 0.85)
			NM_Bones = false
			Dodge = false
			canDodge = true
		elseif Bones_beat == 0 and Bones_random == 1 and Dodge == false then
			objectPlayAnimation('Sans_Shit_NM', 'Bones boi', false)
			playSound('sans/sansattack', 0.7)
			runTimer('Bone_end', 0.85)
			NM_Bones = false
			Dodge = false
			canDodge = true
		elseif Bones_beat == 0 and Bones_random == 2 and Dodge == false then
			setProperty('health', 0)
			objectPlayAnimation('Sans_Shit_NM', 'Bones Orange', false)
			playSound('sans/sansattack', 0.7)
			playSound('sans/utDie', 0.7)
			runTimer('Bone_end', 0.85)
			NM_Bones = false
			Dodge = false
			canDodge = true
		elseif Bones_beat == 0 and Bones_random == 2 and Dodge == true then
			objectPlayAnimation('Sans_Shit_NM', 'Bones Orange', false)
			setProperty('boyfriend.alpha', 0)
			addLuaSprite('nm bf dodge', true);
			objectPlayAnimation('nm bf dodge', 'Dodge', true)
			playSound('sans/sansattack', 0.7)
			characterPlayAnim('boyfriend', 'dodge', true)
			setProperty('boyfriend.specialAnim',true)
			runTimer('Bone_end', 0.85)
			NM_Bones = false
			Dodge = false
			canDodge = true
		end
	end
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'Bone_end' then
		removeLuaSprite('DodgeMechs', false)
		removeLuaSprite('DodgeMechs_ut', false)
		removeLuaSprite('Cardodge', false)
		removeLuaSprite('Chara dodge', false)
		removeLuaSprite('Chara hurt', false)
		removeLuaSprite('bf dodge', false)
		removeLuaSprite('Sans_Shit_NM', false)
		setProperty('boyfriend.alpha', 1)
	end
end

DisableBfNotes = false

function onUpdate()
	if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.SPACE') and Bones == true and canDodge == true then
		objectPlayAnimation('dodge button','Dodge Click', true)
	    playSound('sans/dodge', 0.5)
		Dodge = true
		canDodge = false
	end
	if getPropertyFromClass('flixel.FlxG', 'keys.justPressed.SPACE') and NM_Bones == true and canDodge == true then
		objectPlayAnimation('dodge button','Dodge Click', true)
	    playSound('sans/dodge', 0.5)
		Dodge = true
		canDodge = false
	end

	if DisableBfNotes then
        disableNotes(true,true)
		bfAnim = getProperty('boyfriend.animation.curAnim.name')
        if getProperty('boyfriend.animation.curAnim.finished') and bfAnim == 'dodge' or bfAnim ~= 'dodge' then
            disableNotes(true,false)
            DisableBfNotes = false
        end
    end
	if getProperty('nm bf dodge.animation.curAnim.finished') then
		removeLuaSprite('nm bf dodge', false)
		setProperty('boyfriend.alpha', 1)
	end
end

function disableNotes(mustPress,disable)
    for i = 0,getProperty('notes.length')-1 do
        if getPropertyFromGroup('notes', i, 'mustPress') == mustPress then
			setPropertyFromGroup('notes', i, 'noAnimation', disable)
        end
    end
end