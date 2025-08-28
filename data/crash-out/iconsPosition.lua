playVideo = true;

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

    makeAnimatedLuaSprite('Goop', 'Goop', 263, useY)
    addAnimationByPrefix('Goop', 'Goop', 'Goop', 6, true)
    scaleObject("Goop", 1.2, 1.2)
    setScrollFactor("Goop", 0, 0)
    addLuaSprite('Goop', false)
    setObjectCamera('Goop', 'HUD')
    playAnim('Goop', 'Goop', true)
    setObjectOrder('Goop', 25)
    setObjectOrder('iconP2', 26)
    setProperty('Goop.antialiasing', false)
    addToGroup('uiGroup', 'Goop')
end

function onStepHit()
    if curStep < 1032 then
        for notesLength = 0, getProperty('notes.length') do
            if getPropertyFromGroup('notes', notesLength, 'hitHealth') > 0 and getProperty('health') > 1 then
                setPropertyFromGroup('notes', notesLength, 'hitHealth', 0)
            end

            if getProperty('health') > 1 then
                setProperty('health', 1);
            end
        end
    end

    if curStep == 1032 then
        playSound('Boom', 0.6)
        doTweenAngle('Goop1', 'Goop', 360, 1, 'QuadOut')
        doTweenX('Goop2', 'Goop', -600, 1, 'QuadOut')
        doTweenY('Goop3', 'Goop', -800, 1, 'QuadOut')
        doTweenAlpha('Goop4', 'Goop', 0, 1, 'QuadOut')
    end

    if curStep == 1064 then
        removeLuaSprite('Goop')
    end
end

function opponentNoteHit()
    health = getProperty('health')
    if getProperty('health') > 0.1 then
        if curStep < 1032 then
            setProperty('health', health - 0.01);
        else
            setProperty('health', health - 0.005);
        end
    end
end

function onEndSong()
    if isStoryMode and not seenCutscene then
        if playVideo then
            startVideo('Aftermath');
            playVideo = false;
            return Function_Stop;
        end
    end
    return Function_Continue;
end
