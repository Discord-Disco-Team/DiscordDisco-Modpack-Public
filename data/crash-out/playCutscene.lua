playVideo = true;

function onStartCountdown()
    if isStoryMode and not seenCutscene then
        if playVideo then
            startVideo('crashout');
            playVideo = false;
            return Function_Stop;
        end
    end
    return Function_Continue;
end

function onEndSong()
    if isStoryMode and not seenCutscene then
        if playVideo then
            startVideo('Aftermath');
            playVideo = false;
            return Function_Stop;
        end
    end
    return Function_Continue;
end
