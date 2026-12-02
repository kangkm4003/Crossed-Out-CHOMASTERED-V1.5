function onCreate() --original crossed out https://gamebanana.com/mods/390076
    --cuphead phase 1
    makeLuaSprite('BG-00', 'stage/cuphead/BG-00', -1500, -400);
	setScrollFactor('BG-00', 0.6, 0.6);
	scaleObject('BG-00', 3.2, 3.2);

	makeLuaSprite('BG-01', 'stage/cuphead/BG-01', -1500, -350);
	setScrollFactor('BG-01', 0.8, 0.8);
	scaleObject('BG-01', 3.2, 3.2);
	
	makeLuaSprite('Foreground', 'stage/cuphead/Foreground', -1500, -495);
	setScrollFactor('Foreground', 1, 1);
	scaleObject('Foreground', 3.2, 3.2);

	makeAnimatedLuaSprite('CUpheqdshid','stage/cuphead/CUpheqdshid', -350, -200)
	addAnimationByPrefix('CUpheqdshid','Cupheadshit_gif instance ','Cupheadshit_gif instance',24, true)
	setScrollFactor('CUpheqdshid', 0, 0);
	scaleObject('CUpheqdshid', 1, 1);
	screenCenter('CUpheqdshid', 'xy')
	setObjectCamera('CUpheqdshid', 'other');

	makeAnimatedLuaSprite('Grainshit','stage/cuphead/Grainshit', -350, -200)
	addAnimationByPrefix('Grainshit','Geain instance','Geain instance',24, true)
	setScrollFactor('Grainshit', 0, 0);
	scaleObject('Grainshit', 1, 1);
	screenCenter('Grainshit', 'xy')
	setObjectCamera('Grainshit', 'hud');

	--cuphead phase 2
	
	makeLuaSprite('CH-RN-00', 'stage/cuphead/CH-RN-00', -1500, -400);
	setScrollFactor('CH-RN-00', 0.6, 0.6);
	scaleObject('CH-RN-00', 3.2, 3.2);

	makeLuaSprite('CH-RN-01', 'stage/cuphead/CH-RN-01', -1500, -350);
	setScrollFactor('CH-RN-01', 0.8, 0.8);
	scaleObject('CH-RN-01', 3.2, 3.2);

	makeLuaSprite('CH-RN-02', 'stage/cuphead/CH-RN-02', -1500, -495);
	setScrollFactor('CH-RN-02', 1, 1);
	scaleObject('CH-RN-02', 3.2, 3.2);

	makeAnimatedLuaSprite('NewRAINLayer01','stage/cuphead/NewRAINLayer01', -350, -200)
	addAnimationByPrefix('NewRAINLayer01','RainFirstlayer','RainFirstlayer',24, true)
	setScrollFactor('NewRAINLayer01', 0, 0);
	scaleObject('NewRAINLayer01', 1, 1);
	screenCenter('NewRAINLayer01', 'xy')
	setObjectCamera('NewRAINLayer01', 'Other');

	makeAnimatedLuaSprite('NewRAINLayer02','stage/cuphead/NewRAINLayer02', -350, -200)
	addAnimationByPrefix('NewRAINLayer02','RainFirstlayer instance','RainFirstlayer instance',24, true)
	setScrollFactor('NewRAINLayer02', 0, 0);
	scaleObject('NewRAINLayer02', 1, 1);
	screenCenter('NewRAINLayer02', 'xy')
	setObjectCamera('NewRAINLayer02', 'Other');

	--sans phase 1

	makeLuaSprite('hall', 'stage/sans/hall', -1200, -100);
	setScrollFactor('hall', 1, 1);
	scaleObject('hall', 1.7, 1.7);

	makeLuaSprite('!', 'effect/sans/!', 300, 480);
    scaleObject('!', 10, 10);
	setProperty('!.antialiasing', false);

	makeLuaSprite('Sans_Dark', 'effect/Dark', -3300, -495);
    setScrollFactor('Sans_Dark', 1, 1);
	scaleObject('Sans_Dark', 3.2, 3.2);

	--sans phase 2

	makeLuaSprite('battle', 'stage/sans/battle', -1550, -250);
	setScrollFactor('hall', 1, 1);
	scaleObject('battle', 1, 1);

	--sans phase 3(genoside)

	makeLuaSprite('halldark', 'stage/sans/halldark', -1200, -100);
	setScrollFactor('halldark', 1, 1);
	scaleObject('halldark', 1.7, 1.7);

	--sans phase 3(pacifist)

	--Guitar Solo

	makeAnimatedLuaSprite('Chara','characters/Chara', 100, 570)
	addAnimationByPrefix('Chara','gdgdg instance','gdgdg instance',24, false)
	setScrollFactor('Chara', 1, 1);
	scaleObject('Chara', 1, 1);
    setProperty("Chara.alpha",0)

	--bendy phase 1

	makeLuaSprite('MidGrounUTS', 'stage/bendy/MidGrounUTS', -1500,-700);
	setScrollFactor('MidGrounUTS', 1, 1);
	scaleObject('MidGrounUTS', 1, 1);

	makeLuaSprite('BackgroundwhereDEEZNUTSfitINYOmOUTH', 'stage/bendy/BackgroundwhereDEEZNUTSfitINYOmOUTH', -1500,-700);
	setScrollFactor('BackgroundwhereDEEZNUTSfitINYOmOUTH', 0.9, 0.9);
	scaleObject('BackgroundwhereDEEZNUTSfitINYOmOUTH', 1, 1);

	makeLuaSprite('BACKBACKgROUND', 'stage/bendy/BACKBACKgROUND', -1100,-700);
	setScrollFactor('BACKBACKgROUND', 0.8, 0.8);
	scaleObject('BACKBACKgROUND', 1, 1);

	makeAnimatedLuaSprite('Trans','effect/bendy/Trans', 0, 0)
	addAnimationByPrefix('Trans','beb instance','beb instance',24, false)
	setObjectCamera('Trans','Other')
	setProperty('Trans.alpha', 0)

	--bendy phase 2

	makeAnimatedLuaSprite('Fuck_the_hallway','stage/bendy/Fuck_the_hallway', -17850,-700)
	addAnimationByPrefix('Fuck_the_hallway','Loop01 instance ','Loop01 instance',60, true)
    setScrollFactor('Fuck_the_hallway', 1, 1);
	scaleObject('Fuck_the_hallway', 3, 3);

    makeAnimatedLuaSprite('Fuck_the_hallway2','stage/bendy/Fuck_the_hallway', -17850,-700)
    addAnimationByPrefix('Fuck_the_hallway2','Tunnel instance ','Tunnel instance',60, true)
    setScrollFactor('Fuck_the_hallway2', 1, 1);
	scaleObject('Fuck_the_hallway2', 3, 3);

	--FINAL STAGE phase 1

	makeLuaSprite('Final_Stars3', 'Final_Stars3', -2280, -600);
	setScrollFactor('Final_Stars3', 0.2, 0.2);
	scaleObject('Final_Stars3', 1.5, 1.5);

	makeLuaSprite('Final_Stars4', 'stage/FINAL/Final_Stars4', -2280, -600);
	setScrollFactor('Final_Stars4', 0.05, 0.05);
	scaleObject('Final_Stars4', 1.5, 1.5);

	makeLuaSprite('Final_Stars5', 'stage/FINAL/Final_Stars3', -2280, -600);
	setScrollFactor('Final_Star5', 1.4, 1.4);
	scaleObject('Final_Stars5', 3, 3);

	makeLuaSprite('Final_Stars6', 'stage/FINAL/Final_Stars4', -3030, -600);
	setScrollFactor('Final_Stars6', 1.2, 1.2);
	scaleObject('Final_Stars6', 3, 3);

	makeAnimatedLuaSprite('Final_Base1','stage/FINAL/Final_Base', -310, 650)
	addAnimationByPrefix('Final_Base1','Ground Bop instance1 ','Ground Bop instance ', 24, false)
	scaleObject('Final_Base1', 2, 2);

	makeAnimatedLuaSprite('Final_Base2','stage/FINAL/Final_Base', -2750, 490)
	addAnimationByPrefix('Final_Base2','Ground Bop instance2 ','Ground Bop instance ', 24, false)
	scaleObject('Final_Base2', 4.5, 3);

	--effect

	makeLuaSprite('serious', 'effect/serious', -3300, -495);
	setScrollFactor('serious', 1, 1);
	scaleObject('serious', 3.2, 3.2);

	makeLuaSprite('Dark', 'effect/Dark', -3300, -495);
	setScrollFactor('Dark', 1, 1);
	scaleObject('Dark', 3.2, 3.2);
	setProperty("Dark.alpha", 1)

	
	addLuaSprite('BG-00', false);
    addLuaSprite('BG-01', false);
    addLuaSprite('Foreground', false);
    addLuaSprite('serious', true);
	addLuaSprite('Dark', false);
	addLuaSprite('CUpheqdshid', true);
	addLuaSprite('Grainshit', true);

	setProperty('healthBar.alpha', 0)
	setProperty('iconP1.alpha', 0)
	setProperty('iconP2.alpha', 0)

	makeLuaSprite('dark', 'effect/Dark', 0, 0)
	setScrollFactor('dark', 0, 0)
	scaleObject('dark', 1.5, 1.5)
	setBlendMode('dark', 'overlay') -- this does not work for some reason (they said it's Haxe problem)
	screenCenter('dark', 'xy')
end

function onCreatePost()
	setProperty('healthBar.alpha', 0)
	setProperty('iconP1.alpha', 0)
	setProperty('iconP2.alpha', 0)
end

time = 0

function onUpdate(elapsed)
    time = time + elapsed
    setProperty('dark.alpha', (math.sin(time)*0.25)+0.25)
end

-- if not lowQuality then
-- end
