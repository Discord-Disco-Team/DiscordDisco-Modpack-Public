function onUpdatePost(elapsed)
    setProperty("iconP1.x", 950)
    setProperty("iconP2.x", 175)
end

function onSongStart()
    playSound('Disc_404_DYING', 0, "beepbeep")
end

function onStepHit()
    if getProperty('health') <= 0.5 then
    setSoundVolume("beepbeep", 1)
    else
    setSoundVolume("beepbeep", 0)
    end
end