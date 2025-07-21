function onCreate()
    -- background shit

    makeLuaSprite('alley', 'AlleyBg', -700, -650);
    setLuaSpriteScrollFactor('alley', 0.3, 0.3);
    scaleObject('alley', 2.5, 2.5);

    makeLuaSprite('alley2', 'AlleyFront', -700, -650);
    setLuaSpriteScrollFactor('alley2', 1.0, 1.0);
    scaleObject('alley2', 2.5, 2.5);

    addLuaSprite('alley', false);
    addLuaSprite('alley2', false);
end

function onStepHit()
    if curStep == 840 and songPath == "gift-code" then
        doTweenY("LolTest", "alley", 800, 1, 'BackIn')
        toggleWindowTransparency(true)
    end
end

function onEndSong()
    toggleWindowTransparency(false)
end

function onGameOver()
    toggleWindowTransparency(false)
end
