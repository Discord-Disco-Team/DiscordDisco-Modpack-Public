function onCreatePost()
    -- background shit

    for i = 1,50 do
    randomSize = getRandomFloat(0.05, 0.2)
    makeLuaSprite(i, 'Shatterstar', getRandomInt(-900, 2350), getRandomInt(-570, 500))
    setLuaSpriteScrollFactor(i, randomSize, randomSize);
    scaleObject(i, randomSize, randomSize);
    --setProperty(i..".color", string.format("%x", getRandomInt(100, 205))..string.format("%x", getRandomInt(100, 205))..string.format("%x", getRandomInt(100, 205)))
    setProperty(i..".alpha", getRandomFloat(0.5, 1))
    addLuaSprite(i, false);
    end

    makeLuaSprite('floor', 'ShatteringFloor', -245, -1300);
    scaleObject('floor', 2, 2);

    setVanishOffset(245, -100)
    setPerspective('floor', 0.5)

    addLuaSprite('floor', false);
end