function onCreatePost()
    setOnLuas("missesLeftHealth", 15)
    setOnLuas("maxMissesHealth", 20)
    switchHealthStyle('energy', 0.6, 'bar-default', 'energyico')

    for strumLineNotes = 0, 3 do
        setPropertyFromGroup('strumLineNotes', strumLineNotes, 'visible', false)
    end
end
