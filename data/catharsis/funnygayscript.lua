function onCreatePost()
    for strumLineNotes = 0, 3 do
        setPropertyFromGroup('strumLineNotes', strumLineNotes, 'visible', false)
    end

    setOnLuas("missesLeftHealth", 15)
    setOnLuas("maxMissesHealth", 20)
end

function onSongStart()
    switchHealthStyle('energy', 0.6);
end
