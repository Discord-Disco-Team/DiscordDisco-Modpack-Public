function onCreate()
    -- background shit

    makeLuaSprite('room', 'crayroom', -600, -400);
    setLuaSpriteScrollFactor('room', 1, 1);
    scaleObject('room', 1.7, 1.7);

    addLuaSprite('room', false);
end
