playVideo = true;

function onStartCountdown()
    if isStoryMode and not seenCutscene then
        if playVideo then
            startVideo('pull_up');
            playVideo = false;
            return Function_Stop;
        end
    end
    return Function_Continue;
end
