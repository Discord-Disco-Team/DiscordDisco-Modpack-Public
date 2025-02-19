function onEvent(name, v1, v2)
    if name == 'Window_position_randomizer' then
    setPropertyFromClass('openfl.Lib','application.window.x', math.random(-100,100))
    setPropertyFromClass('openfl.Lib','application.window.y', math.random(-100,100))
    end
end