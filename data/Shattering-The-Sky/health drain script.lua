function onBeatHit()
    --if gameGimmicks == false then
        health = getProperty('health')
        if getProperty('health') > 0.25 then
            setProperty('health', health -0.01);
        end
    --end
end