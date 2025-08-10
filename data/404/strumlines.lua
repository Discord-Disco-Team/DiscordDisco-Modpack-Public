function onCreate()
    OGscroll = getPropertyFromClass('backend.ClientPrefs', 'data.downScroll')
    setProperty("skipCountdown", true)
    setPropertyFromClass('backend.ClientPrefs', 'data.downScroll', false)

    if difficultyName == "Basic" then
        setObjectCamera('uiGroup', "Game")
        setProperty('uiGroup.y', '200')
    end
end

function onDestroy()
    if OGscroll == true then
        setPropertyFromClass('backend.ClientPrefs', 'data.downScroll', true)
    else
        setPropertyFromClass('backend.ClientPrefs', 'data.downScroll', false)
    end
end

function onSongStart()
    time = 19

    for strumLineNotes = 0, 3 do
        setPropertyFromGroup('playerStrums', strumLineNotes, 'downScroll', false)
        setPropertyFromGroup('playerStrums', strumLineNotes, 'rgbShader.r', getColorFromHex('FF0000'));
        setPropertyFromGroup('playerStrums', strumLineNotes, 'rgbShader.g', getColorFromHex('00FF00'));
        setPropertyFromGroup('playerStrums', strumLineNotes, 'rgbShader.b', getColorFromHex('0000FF'));
        setPropertyFromGroup('opponentStrums', strumLineNotes, 'downScroll', true)
    end

    for i = 0, getProperty('unspawnNotes.length') - 1 do
        if getProperty('unspawnNotes[' .. i .. '].isSustainNote') then
            setProperty('unspawnNotes[' .. i .. '].flipY', not getProperty('unspawnNotes[' .. i .. '].mustPress'));
        end
        setProperty('unspawnNotes[' .. i .. '].rgbShader.r', getColorFromHex('FF0000'));
        setProperty('unspawnNotes[' .. i .. '].rgbShader.g', getColorFromHex('00FF00'));
        setProperty('unspawnNotes[' .. i .. '].rgbShader.b', getColorFromHex('0000FF'));
        setProperty('unspawnNotes[' .. i .. '].noteSplashData.r', getColorFromHex('306850'));
        setProperty('unspawnNotes[' .. i .. '].noteSplashData.g', getColorFromHex('87c06c'));
    end

    -- *your notes* --
    -- !your note 1
    noteTweenX("x5", 4, 92, time, "quadInOut");
    noteTweenAngle("r5", 4, 360, time, "quadInOut");
    noteTweenAlpha("o5", 4, 1, time, "quadInOut");
    -- !your note 2
    noteTweenX("x6", 5, 203, time, "quadInOut");
    noteTweenAngle("r6", 5, 360, time, "quadInOut");
    noteTweenAlpha("o6", 5, 1, time, "quadInOut");
    -- !your note 3
    noteTweenX("x7", 6, 314, time, "quadInOut");
    noteTweenAngle("r7", 6, 360, time, "quadInOut");
    noteTweenAlpha("o7", 6, 1, time, "quadInOut");
    -- !your note 4
    noteTweenX("x8", 7, 425, time, "quadInOut");
    noteTweenAngle("r8", 7, 360, time, "quadInOut");
    noteTweenAlpha("o8", 7, 1, time, "quadInOut");

    -- *opp notes* --
    noteTweenX("x1", 0, 740, time, "quadInOut");
    noteTweenY("y1", 0, 500, time, "quadInOut");
    noteTweenAngle("r1", 0, -360, time, "quadInOut");
    noteTweenAlpha("o1", 0, 0.4, time, "quadInOut");
    -- opp note 1 
    noteTweenX("x2", 1, 852, time, "quadInOut");
    noteTweenY("y2", 1, 500, time, "quadInOut");
    noteTweenAngle("r2", 1, -360, time, "quadInOut");
    noteTweenAlpha("o2", 1, 0.4, time, "quadInOut");
    -- opp note 2 
    noteTweenX("x3", 2, 963, time, "quadInOut");
    noteTweenY("y3", 2, 500, time, "quadInOut");
    noteTweenAngle("r3", 2, -360, time, "quadInOut");
    noteTweenAlpha("o3", 2, 0.4, time, "quadInOut");
    -- opp note 3
    noteTweenX("x4", 3, 1075, time, "quadInOut");
    noteTweenY("y4", 3, 500, time, "quadInOut");
    noteTweenAngle("r4", 3, -360, time, "quadInOut");
    noteTweenAlpha("o4", 3, 0.4, time, "quadInOut");
end

function onUpdate()
    if curStep == 444 then
        noteTweenAlpha("lol", 0, 0, 1, "quadInOut")
        noteTweenAlpha("lol1", 1, 0, 1, "quadInOut")
        noteTweenAlpha("lol2", 2, 0, 1, "quadInOut")
        noteTweenAlpha("lol3", 3, 0, 1, "quadInOut")
    end
end
