function onCreate() --Preload
	precacheImage('stage/cuphead/nightmarecupbg')
	precacheImage('stage/cuphead/NMClight')

	precacheImage('effect/cuphead/NMcupheadAttacks')
	precacheImage('effect/cuphead/NMcupheadBull')
	precacheImage('effect/cuphead/NOTE_fire')
	precacheImage('effect/cuphead/NOTE_fire-downscroll')

	precacheImage('noteSplashes/noteSplashes-indie cross')
	precacheImage('noteSplashes/noteSplashes-fire')

	addCharacterToList('nm_cuphead', 'dad')
	addCharacterToList('bf_nm_cup', 'boyfriend')

	precacheSound('cuphead/burnSound')
	precacheSound('cuphead/trolled')
	precacheSound('cuphead/scare_cuphead')

	precacheSound('cuphead/pea0')
	precacheSound('cuphead/pea1')
	precacheSound('cuphead/pea2')
	precacheSound('cuphead/pea3')
	precacheSound('cuphead/pea4')
	precacheSound('cuphead/pea5')
	precacheSound('cuphead/pre_shoot')
	precacheSound('cuphead/parry')

	addluaScript('scripts/credit')
	addluaScript('scripts/Cup_Bigshot')
	addluaScript('scripts/cuphead_pea')
	addluaScript('scripts/ui change')
	addluaScript('scripts/Notmobilegameanymore')
	addluaScript('scripts/misc script')
	addluaScript('scripts/smoothcam')
end
