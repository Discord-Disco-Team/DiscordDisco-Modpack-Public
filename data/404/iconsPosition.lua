function onUpdatePost(elapsed)
    setProperty("iconP1.x", 950)
    setProperty("iconP2.x", 175)
end

precacheSound('disc_404_dying/ding1')
precacheSound('disc_404_dying/ding2')

function onSongStart()
    removeHScript("scripts/catchup.hx")
end

function onStepHit()
    if getProperty('health') <= 0.5 and curBeat % 2 == 0 then
        if curStep % 4 == 0 then
            playSound('disc_404_dying/ding1', 1, "beepbeep")
        end
        if curStep % 4 == 2 then
            playSound('disc_404_dying/ding2', 1, "beepbeep")
        end
    end
end
