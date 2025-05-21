function onCreate()
    -- background shit

    makeLuaSprite('Sky', 'Trashy/BurgerSKY', -600, -400);
    setLuaSpriteScrollFactor('Sky', 0, 0);
    scaleObject('Sky', 1.3, 1.3);

    makeLuaSprite('City', 'Trashy/BurgerCITY', -600, -400);
    setLuaSpriteScrollFactor('City', 0.2, 0.2);
    scaleObject('City', 1.3, 1.3);

    makeLuaSprite('Ground', 'Trashy/BurgerBG', -600, -400);
    setLuaSpriteScrollFactor('Ground', 1, 1);
    scaleObject('Ground', 1.3, 1.3);

    addLuaSprite('Sky', false);
    addLuaSprite('City', false);
    addLuaSprite('Ground', false);

    close(true);
end
