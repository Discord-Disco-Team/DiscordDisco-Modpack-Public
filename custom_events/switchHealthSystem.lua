function onEvent(name, value1, value2)
    if name == "switchHealthSystem" then
        switchHealthStyle(value1, value2, 'bar-globe')
    end
end