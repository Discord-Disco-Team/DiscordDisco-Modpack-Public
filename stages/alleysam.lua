 function onCreate()
        -- background shit
        
        makeLuaSprite('SamBG', 'SamZone/SamBG', -350, -250);
        setLuaSpriteScrollFactor('SamBG', 1.0, 1.0);
        scaleObject('SamBG', 1.2, 1.2);
    
        makeAnimatedLuaSprite('dude', 'SamZone/dude', 400, 40)
        addAnimationByPrefix('dude', 'idle', 'dude', 24 , true)
        setScrollFactor('dude', 1, 1);
        scaleObject('dude', 1.1, 1.1);

        makeAnimatedLuaSprite('zoe', 'SamZone/zoe', 800, 240)
        addAnimationByPrefix('zoe', 'idle', 'zoe', 24 , true)
        setScrollFactor('zoe', 1, 1);
        scaleObject('zoe', 1.1, 1.1);
        
        addLuaSprite('SamBG', false)
        addLuaSprite('dude',false)
        addLuaSprite('zoe',false)
end

function onBeatHit()
        if curBeat % 2 == 0 then
        playAnim('dude', 'idle', true)
        playAnim('zoe', 'idle', true)
        end
end