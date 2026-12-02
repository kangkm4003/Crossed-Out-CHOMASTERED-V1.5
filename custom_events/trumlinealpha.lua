function onEvent(name, value1, value2)
    if name == 'trumlinealpha' then
        noteTweenAlpha('dadTween1', 0, 0.5, 0.01, 'linear')
        noteTweenAlpha('dadTween2', 1, 0.5, 0.01, 'linear')
        noteTweenAlpha('dadTween3', 2, 0.5, 0.01, 'linear')
        noteTweenAlpha('dadTween4', 3, 0.5, 0.01, 'linear')
    end
end