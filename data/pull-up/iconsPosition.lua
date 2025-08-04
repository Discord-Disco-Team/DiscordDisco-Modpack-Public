function onCreate()
    Land = getProperty("boyfriend.y") - 225
    ResetX = getProperty("dad.x")
    ResetY = getProperty("dad.y")
end

function onUpdatePost(elapsed)
    setProperty("iconP1.x", 950, 50)
    setProperty("iconP2.x", 175, 50)
end

function onUpdate()
    if curStep == 562 then
        triggerEvent('Play Animation', "bum", "dad")
        doTweenY('Car', 'dad', -500, 1.2, 'QuadInOut')
        doTweenX('Car1', 'dad', -2000, 1.2, 'QuadInOut')
        doTweenAngle('Car3', 'dad', 360, 1.2, 'QuadInOut')
    end

    if curStep == 568 then
        setProperty('dad.y', Land)
        triggerEvent('Change Character', 'dad', 'capycara')
        removeLuaSprite('Carlol')
    end

    if curStep == 824 then
        doTweenX('Car2', 'dad', -2000, 0.5, 'QuadInOut')
    end

    if curStep == 831 then
        triggerEvent('Change Character', 'dad', 'Trashboat')
        setProperty('dad.y', ResetY)
        setProperty('dad.x', ResetX)
        setProperty('dad.alpha', 0)
    end

    if curStep == 832 then
        setProperty('dad.alpha', 1)
    end
end
