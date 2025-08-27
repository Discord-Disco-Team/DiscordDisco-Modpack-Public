function onEndSong()
    if isStoryMode then
        if misses > 10 then
            callMethodFromClass("states.PlayState", "storyPlaylist.insert", {1, "Moderator"});
        else
            callMethodFromClass("states.PlayState", "storyPlaylist.insert", {1, "Gaylord"});
        end
    end
end

function opponentNoteHit()
    if curStep > 870 and misses <= 10 then
        health = getProperty('health')
        if getProperty('health') > 0.1 then
            setProperty('health', health - 0.01);
        end
    end
end
