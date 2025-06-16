function onCreate()
    -- background shit

    makeLuaSprite('BurgerKBack', 'BurgerKBack', 0, -10);
    setLuaSpriteScrollFactor('BurgerKBack', 1, 1);
    scaleObject('BurgerKBack', 1.7, 1.7);

    makeLuaSprite('BurgerKFront', 'BurgerKFront', 0, -10);
    setLuaSpriteScrollFactor('BurgerKFront', 1, 1);
    scaleObject('BurgerKFront', 1.7, 1.7);

    addLuaSprite('BurgerKBack', false);
    addLuaSprite('BurgerKFront', false);
    setObjectOrder('BurgerKFront', 21)
    setObjectOrder('dad', 22)
end

function onSongStart()
    setObjectOrder('BurgerKFront', 21)
    setObjectOrder('dad', 22)
end
