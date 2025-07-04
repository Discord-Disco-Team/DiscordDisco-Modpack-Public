function onUpdatePost(elapsed)
    setProperty("iconP1.x", 950, 50)
    setProperty("iconP2.x", 175, 50)
end

function onCreate()
    if downscroll == true then
        useY = -197
    elseif downscroll == false then
        useY = 365
    end

    makeAnimatedLuaSprite('Eye', 'Eye', 100, -200)
    addAnimationByPrefix('Eye', 'Eye', 'Eye', 8, true)
    scaleObject("Eye", 1.8, 1.8)
    setProperty('Eye.antialiasing', false)
    setScrollFactor("Eye", 0, 0)

    makeAnimatedLuaSprite('Goop', 'Goop', 263, useY)
    addAnimationByPrefix('Goop', 'Goop', 'Goop', 6, true)
    scaleObject("Goop", 1.2, 1.2)
    setProperty('Goop.antialiasing', false)
    setScrollFactor("Goop", 0, 0)

    makeLuaSprite('Black')
    makeGraphic("Black", screenWidth * 5, screenHeight * 5, '000000')
    screenCenter('Black')

    makeLuaSprite('health', "healthBar", 0, 0)
    setObjectCamera('health', 'Other')
    screenCenter('health')
    addLuaSprite('health')
    setProperty('health.alpha', 0)
    addLuaSprite('health')

    makeLuaSprite('BlackCube')
    makeGraphic("BlackCube", 500, 100, '000000')
    setObjectCamera('BlackCube', 'Other')
    setProperty('BlackCube.x', 145)
    setProperty('BlackCube.y', 150)
    addLuaSprite('BlackCube')
    setProperty('BlackCube.visible', false)

    makeLuaText('textWarning', "Warning: Halved Health", 0, 0, 0)
    setTextSize("textWarning", 25)
    screenCenter('textWarning')
    setProperty('textWarning.y', 420)
    setObjectCamera("textWarning", 'Other')
    setProperty('textWarning.alpha', 0)
    addLuaText('textWarning')
    setProperty('textWarning.antialiasing', false)
    setTextAlignment("textWarning", 'center')
end

function onStepHit()
    if curStep == 776 then
        triggerEvent('Camera Follow Pos', '600', '350')
        setProperty('boyfriend.alpha', 0)
        setProperty('dad.alpha', 0)
        addLuaSprite('Black')
    end

    if curStep == 908 then
        setProperty('boyfriend.alpha', 1)
    end

    if curStep == 987 then
        addLuaSprite('Eye', false)
        playAnim('Eye', 'Eye', true)
    end

    if curStep == 1028 then
        doTweenAlpha("tweenthinglol", "health", 1, 0.5, "Linear")
        doTweenAlpha("tweenthing2", "textWarning", 1, 0.5, "Linear")
    end

    if curStep == 1034 then
        setProperty('BlackCube.visible', true)
        doTweenY("tweenthingmove", "BlackCube", 280, 0.5, "ExpoInOut")
    end

    if curStep == 1044 then
        doTweenAlpha("tweenthinglol1", "health", 0, 0.5, "ExpoInOut")
        doTweenAlpha("tweenthing21", "textWarning", 0, 0.5, "ExpoInOut")
        doTweenAlpha("tweenthing22", "BlackCube", 0, 0.5, "ExpoInOut")
    end

    if curStep == 1048 then
        removeLuaSprite('BlackCube')
        removeLuaSprite('health')
        removeLuaText('textWarning')
        triggerEvent('Camera Follow Pos', '', '')
        setProperty('dad.alpha', 1)
        setProperty('health', 1)
        if getProperty("boyfriend.curCharacter") == 'luifann-player' then
            triggerEvent('Change Character', 'bf', 'ttfan')
        end
        removeLuaSprite('Black')
        removeLuaSprite('Eye')

        setObjectCamera('Goop', 'HUD')
        setObjectOrder('Goop', 29)
        setObjectOrder('iconP2', 30)
        addToGroup('uiGroup', 'Goop')
        addLuaSprite('Goop', false)
        playAnim('Goop', 'Goop', true)
    end
end

function onUpdate()
    if curStep > 1048 then
        for notesLength = 0, getProperty('notes.length') do
            if getPropertyFromGroup('notes', notesLength, 'hitHealth') > 0 and getProperty('health') > 1 then
                setPropertyFromGroup('notes', notesLength, 'hitHealth', 0)
            end

            if getProperty('health') > 1 then
                setProperty('health', 1);
            end
        end
    end
end

function opponentNoteHit()
    if curStep > 1048 then
        health = getProperty('health')
        if getProperty('health') > 0.1 then
            setProperty('health', health - 0.01);
        end
    end
end
