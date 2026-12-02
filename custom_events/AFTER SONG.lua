function onCreate()
	makeLuaText('nightmare', 'NIGHTMARE IS COMING', 0, 330, 350);
	setTextFont('nightmare', 'wingdings.ttf')
	setObjectCamera('nightmare', 'other')
	setTextAlignment('nightmare', 'center')
	setTextSize('nightmare', 30)
	setProperty('nightmare.alpha', 0)
	addLuaText('nightmare')

	makeLuaText('darker', 'DARKER DARKER YET DARKER', 0, 330, 350)
	setTextFont('darker', 'wingdings.ttf')
	setObjectCamera('darker', 'other')
	setTextAlignment('darker', 'center')
	setTextSize('darker', 30)
	setProperty('darker.alpha', 0)
	addLuaText('darker')

end

function onEvent(name, value1, value2, strumTime) --🕈︎☟︎✡︎ ✌︎☼︎☜︎ ✡︎⚐︎🕆︎ ☟︎☜︎☼︎☜︎✍︎
	if name == 'AFTER SONG' then
		if misses <= 0 and rating >= 0.9 then
			doTweenAlpha('nightmare_text_fadein', 'nightmare', 0.05, 2, 'linear')
		else
			doTweenAlpha('darker_text_fadein', 'darker', 0.05, 2, 'linear')
		end
	end
end
