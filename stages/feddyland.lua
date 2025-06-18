function onCreate()
    -- background shit

    makeLuaSprite('feddyland', 'feddyland', -900, 75)
    setLuaSpriteScrollFactor('feddyland', 1.0, 1.0)
    setProperty('feddyland.antialiasing', false)
    scaleObject('feddyland', 2, 2)

    makeAnimatedLuaSprite('hungry', 'hungry', -250, 250)
    addAnimationByPrefix('hungry', 'dance', 'idle', 12, true)
    objectPlayAnimation('hungry', 'dance', false)
    setProperty('hungry.antialiasing', false)
    setScrollFactor('hungry', 0.9, 0.9)

    makeLuaSprite('guys', 'guys', -700, 75)
    setLuaSpriteScrollFactor('guys', 1.0, 1.0)
    setProperty('guys.antialiasing', false)
    scaleObject('guys', 2, 2)

    addLuaSprite('feddyland', false)
    addLuaSprite('guys', false)
    addLuaSprite('hungry', false)
    setProperty('guys.alpha', 0)

end

function onUpdate()
    if curStep == 1024 then
        setProperty('guys.alpha', 1)
        doTweenY('uptween', 'guys', 40, 0.3, 'expoInOut')
    end
end

function onTweenCompleted(tag)
    if tag == 'uptween' then
        doTweenY('downtween', 'guys', 60, 0.1, 'expoInOut')
    elseif tag == 'downtween' then
        doTweenY('uptween', 'guys', 40, 0.3, 'expoInOut')
    end
end
