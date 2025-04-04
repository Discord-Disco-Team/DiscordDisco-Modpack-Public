function onCreate()
    Land = getProperty("boyfriend.y") - 100
    ResetX = getProperty("dad.X")
    ResetY = getProperty("dad.y")
end

function onUpdatePost(elapsed)
    setProperty("iconP1.x", 950, 50)    
    setProperty("iconP2.x", 175, 50)
end

function onUpdate()
    if curStep == 560 then
    triggerEvent('Change Character', 'dad', 'shade e')
    setProperty('dad.y', -500)
    setProperty('dad.alpha', 0)
    end

    if curStep == 568 then
    --makeLuaSprite('CarTest', 'TrashCar', -300, 1000)
    --addLuaSprite('CarTest', true)
    doTweenY('Car', 'dad', Land, 0.5, 'ExpoInOut')
    doTweenAlpha('Car1', 'dad', 1, 0.5, 'ExpoInOut')
    end

    if curStep == 824 then
        doTweenX('Car2', 'dad', 1500, 0.5, 'QuadInOut')
    end

    if curStep == 831 then
        triggerEvent('Change Character', 'dad', 'Trash')
        setProperty('dad.y', ResetY)
        setProperty('dad.x', ResetX)
        setProperty('dad.alpha', 0)
    end

    if curStep == 832 then
        setProperty('dad.alpha', 1)
    end
end