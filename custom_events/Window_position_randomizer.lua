function onCreate()
    returnX = getPropertyFromClass('openfl.Lib', 'application.window.x')
    returnY = getPropertyFromClass('openfl.Lib', 'application.window.y')
end

function onEvent(name, v1, v2)
    if name == 'Window_position_randomizer' then
        if v2 == "return" then
            setPropertyFromClass('openfl.Lib', 'application.window.x', returnX)
            setPropertyFromClass('openfl.Lib', 'application.window.y', returnY)
        else
            setPropertyFromClass('openfl.Lib', 'application.window.x', math.random(-100, 100))
            setPropertyFromClass('openfl.Lib', 'application.window.y', math.random(-100, 100))
        end
    end
end

