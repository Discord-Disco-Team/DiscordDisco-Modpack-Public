function onUpdatePost(elapsed)
    setProperty("iconP1.x", 950)
    setProperty("iconP2.x", 175)
end

function onSongStart()
    playSound('Disc_404_DYING', 0, "beepbeep")
    removeHScript("scripts/catchup.hx")
end

function onStepHit()
    if getProperty('health') <= 0.5 then
    setSoundVolume("beepbeep", 1)
    else
    setSoundVolume("beepbeep", 0)
    end
end

function onGameOver()
    stopSound("beepbeep")
end

function onSongEnd()
    stopSound("beepbeep")
end

function onPause()
    pauseSound("beepbeep")
end

function onResume()
    resumeSound("beepbeep")
end