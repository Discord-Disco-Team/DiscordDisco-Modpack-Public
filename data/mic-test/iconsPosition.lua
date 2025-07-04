playVideo = true;

function onUpdatePost(elapsed)
    setProperty("iconP1.x", 950)
    setProperty("iconP2.x", 175)
end

function onEndSong()
    if isStoryMode and not seenCutscene then
        if playVideo then
            startVideo('DQ');
            playVideo = false;
            return Function_Stop;
        end
    end
    return Function_Continue;
end
