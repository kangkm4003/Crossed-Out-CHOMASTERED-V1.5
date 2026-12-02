function onCreate() --Preload
	precacheImage('stage/sans/Nightmare Sans Stage')

	precacheImage('effect/sans/Sans_Shit_NM')
	precacheImage('effect/sans/NOTE_Blue_assets')
	precacheImage('effect/sans/NOTE_Orange_assets')

	precacheImage('noteSplashes/noteSplashes-indie cross')
	precacheImage('noteSplashes/noteSplashes-Blue')
	precacheImage('noteSplashes/noteSplashes-Orenge')

	addCharacterToList('nm_sans', 'dad')
	addCharacterToList('bf_nm_sans', 'boyfriend')

	precacheSound('intro1-sans')
	precacheSound('intro2-sans')
	precacheSound('intro3-sans')
	precacheSound('introGo-sans')
	precacheSound('sans/trolled')
	precacheSound('sans/scare_sans')

	addluaScript('scripts/NM_SANS_SHADOW')
	addluaScript('scripts/BF_NM_SHADOW')
	addluaScript('scripts/San_Bone')

	addluaScript('scripts/credit')
	addluaScript('scripts/ui change')
	addluaScript('scripts/Notmobilegameanymore')
	addluaScript('scripts/misc script')
	addluaScript('scripts/smoothcam')
end
