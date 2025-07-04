function noteMiss(id, direction, noteType, isSustainNote)
    x1 = math.random(100, 1000)
    y1 = math.random(100, 400)
    makeLuaSprite('imageE1', 'nomoreboar', x1, y1);
    x2 = math.random(100, 1000)
    y2 = math.random(100, 400)
    makeLuaSprite('imageE2', 'nomoreboar', x2, y2)
    x3 = math.random(100, 1000)
    y3 = math.random(100, 400)
    makeLuaSprite('imageE3', 'nomoreboar', x3, y3)
    addLuaSprite('imageE1', true);
    addLuaSprite('imageE2', true);
    addLuaSprite('imageE3', true);
    doTweenColor('helloE', 'imageE1', 'FF000000', 0.5, 'quartIn');
    setObjectCamera('imageE1', 'hud');
    doTweenColor('helloE', 'imageE2', 'FF000000', 0.5, 'quartIn');
    setObjectCamera('imageE2', 'hud');
    doTweenColor('helloE', 'imageE3', 'FF000000', 0.5, 'quartIn');
    setObjectCamera('imageE3', 'hud');
    playSound('YouFuckinBitch')
    triggerEvent('Screen Shake', '0.5, 0.005', '0.2, 0.005');
    runTimer('waitE', 0.013);

    function onTimerCompleted(tag, loops, loopsleft)
        if tag == 'waitE' then
            doTweenAlpha('byebyeE', 'imageE1', 0, 0.5, 'linear');
            doTweenAlpha('byebyeE', 'imageE2', 0, 0.5, 'linear');
            doTweenAlpha('byebyeE', 'imageE3', 0, 0.5, 'linear');
        end
    end

    function onTweenCompleted(tag)
        if tag == 'byebyeE' then
            removeLuaSprite('imageE1', true);
            removeLuaSprite('imageE2', true);
            removeLuaSprite('imageE3', true);
        end
    end
end
