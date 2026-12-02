function onEvent(name, value1, value2) --i forgot who made this
    if name == 'Camera_Zoom_Default' then
        doTweenZoom('screenZoom', 'camGame', value1, value2);
        setProperty("defaultCamZoom",value1) 
    end
end