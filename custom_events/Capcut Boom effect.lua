function onCreatePost()
    precacheImage('boom')
    makeAnimatedLuaSprite('boom', 'boom', 0, 0)
    addAnimationByPrefix('boom', 'boom', 'boom', 24, false)
    setObjectCamera('boom', 'other')
    scaleObject("boom", 2.2, 2.2)
    addLuaSprite('boom', true)
    setProperty('boom.alpha', 0)
end

function onEvent(n, v1, v2)
    if n == 'Capcut Boom effect' then
        setProperty('boom.alpha', 1)
        objectPlayAnimation('boom', 'boom', false)
        runTimer('boomRemove', 1.5, 1)
    end
end

function onTimerCompleted(tag, loopsleft)
    if tag == 'boomRemove' then
        setProperty('boom.alpha', 0)
    end
end
