function onEvent(name, value1, value2)
    local value1contents = {}
        value1contents = Split(value1, ',')
        icon = tostring(value1contents[1])
        if icon == nil or icon == '' then
            icon = ''
        end
        string = tonumber(value1contents[2])
        if string == nil or string == '' then
            string = "No Text Entered"
        end
    local value2contents = {}
        value2contents = Split(value2, ',')
        color = tostring(value2contents[1])
        if color == nil or color == '' then
            color = '0xFFFFFF'
        end
        length = tonumber(value2contents[2])
        if length == nil or length == '' then
            length = 1
        end

    if name == "lyric" then

        makeLuaText('captions', 'Lyrics go here', 1000, 150, 500)
        setTextString('captions',  '' .. string)
        setTextFont('captions', 'vcr.ttf')
        setTextColor('captions', color)
        setTextSize('captions', 30);
        addLuaText('captions')
        setObjectCamera('captions', 'other');
        setTextAlignment('captions', 'center')
        runTimer('lyricalTho', length, 1)
        --removeLuaText('captions', true)
	   makeLuaSprite('image', icon, 570, 360, 500);
	   addLuaSprite('image', true);
	   setObjectCamera('image', 'other');
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'lyricalTho' then
        removeLuaText('captions', true)
        removeLuaSprite('image', true);
    end
end
