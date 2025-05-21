function onEventPushed(n, v1, v2)
    if n == 'Flash Camera' then
        makeLuaSprite('flash', nil, 0, 0);
        makeGraphic('flash', screenWidth * 2, screenHeight * 2, 'FFFFFF')
        setObjectCamera('flash', 'camHUD');
        screenCenter('flash', 'xy');
        addLuaSprite('flash', false);
        setProperty('flash.alpha', 0);
    end
end

function onEvent(n, v1, v2)
    if n == 'Flash Camera' then
        setProperty('flash.alpha', 1);
        doTweenAlpha('flTw', 'flash', 0, v1, 'linear')
    end
end
