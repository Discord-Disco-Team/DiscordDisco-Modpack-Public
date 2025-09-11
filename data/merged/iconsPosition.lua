function onUpdatePost(elapsed)
    setProperty("iconP1.x", 950, 50)
    setProperty("iconP2.x", 175, 50)
end

function onCreatePost()
    setOnLuas("missesLeftHealth", 15)
    setOnLuas("maxMissesHealth", 25)
    switchHealthStyle('energy', 0.6, 'bar-merge', 'energyico');
end
