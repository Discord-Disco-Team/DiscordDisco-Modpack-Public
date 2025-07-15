function onCreate()
    if isStoryMode then
        callMethodFromClass("states.PlayState", "storyPlaylist.insert", {1, "Gaylord"});
    end
end

function noteMiss()
    if misses > 10 and isStoryMode then
        setPropertyFromClass("states.PlayState", "storyPlaylist[1]", "Moderator");
    end
end

function opponentNoteHit()
    if curStep > 944 and misses <= 10 then
        health = getProperty('health')
        if getProperty('health') > 0.1 then
            setProperty('health', health - 0.01);
        end
    end
end
