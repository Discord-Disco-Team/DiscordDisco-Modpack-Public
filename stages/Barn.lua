function onCreate()
    -- background shit

    makeLuaSprite('barn', 'barn', -500, -270);
    setLuaSpriteScrollFactor('barn', 1.0, 1.0);
    scaleObject('barn', 3, 3);

    addLuaSprite('barn', false);
    close(true);
end
