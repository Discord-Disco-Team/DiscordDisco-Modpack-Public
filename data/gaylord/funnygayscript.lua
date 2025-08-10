function onCreatePost()
    for strumLineNotes = 0, 3 do
        setPropertyFromGroup('strumLineNotes', strumLineNotes, 'visible', false)
    end

    setOnLuas("missesLeftHealth", 10)
    setOnLuas("maxMissesHealth", 15)
    switchHealthStyle('energy', 0.6);
end



