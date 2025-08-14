function onUpdatePost(elapsed)
    setProperty("iconP1.x", 950)
    setProperty("iconP2.x", 175)
end

function onBeatHit()
    -- if gameGimmicks == false then
    health = getProperty('health')
    if getProperty('health') > 0.25 then
        setProperty('health', health - 0.01);
    end
    -- end
end

function onCreate()
    setProperty("skipCountdown", true)

    toggleWindowTransparency(false)
    if downscroll == true then
        useY = -197
    elseif downscroll == false then
        useY = 365
    end

    makeAnimatedLuaSprite('Goop', 'Goop', 263, useY)
    addAnimationByPrefix('Goop', 'Goop', 'Goop', 6, true)
    scaleObject("Goop", 1.2, 1.2)
    setProperty('Goop.antialiasing', false)
    setScrollFactor("Goop", 0, 0)

    setOnLuas("missesLeftHealth", 20)
    setOnLuas("maxMissesHealth", 25)
end

function onStepHit()
    if curStep == 1536 then
        setObjectCamera('Goop', 'HUD')
        setObjectOrder('Goop', 1000)
        setObjectOrder('iconP2', 1001)
        addToGroup('uiGroup', 'Goop')
        addLuaSprite('Goop', false)
        playAnim('Goop', 'Goop', true)
    end

    if curStep == 1792 then
        toggleWindowTransparency(true)
    end

    if curStep == 2384 then
        toggleWindowTransparency(false)
    end
end

function onUpdate()
    if curStep < 245 and keyJustPressed('alt_act') then
        setPropertyFromClass('states.PlayState', 'startOnTime', 19500) 
        restartSong(true)
    end

    if curStep > 1536 then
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
