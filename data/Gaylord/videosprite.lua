function onStepHit()
    if curStep == 1742 then
        startVideo('gaylordDialogue', false, true);
        setProperty('inCutscene', false);
        setObjectCamera('videoCutscene', 'camHUD');
        setObjectOrder('videoCutscene', 0);
    end
end
