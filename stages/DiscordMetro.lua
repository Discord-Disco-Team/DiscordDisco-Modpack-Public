function onCreate()
    -- background shit

    makeLuaSprite('sky', 'DiscordCity/discordCity-sky', -1541, -522);
    setLuaSpriteScrollFactor('sky', 0, 0);
    scaleObject('sky', 1, 1);

    makeLuaSprite('back', 'DiscordCity/discordCity-back', -1177, -137);
    setLuaSpriteScrollFactor('back', 0.15, 0.15);
    scaleObject('back', 0.9, 0.9);

    makeLuaSprite('mid', 'DiscordCity/discordCity-mid', -1131, -370);
    setLuaSpriteScrollFactor('mid', 0.3, 0.3);
    scaleObject('mid', 1.0, 1.0);

    makeLuaSprite('walls', 'DiscordCity/discordMetro-walls', -1131, -70);
    setLuaSpriteScrollFactor('walls', 0.35, 0.35);
    scaleObject('walls', 1.0, 1.0);

    makeLuaSprite('glasswalls', 'DiscordCity/discordMetro-glassWall', -1331, -170);
    setLuaSpriteScrollFactor('glasswalls', 0.4, 0.4);
    scaleObject('glasswalls', 1.0, 1.0);

    makeLuaSprite('station', 'DiscordCity/discordMetro-station', -1331, -570);
    setLuaSpriteScrollFactor('station', 0.4, 0.4);
    scaleObject('station', 1.0, 1.0);

    makeLuaSprite('tree1', 'DiscordCity/discordMetro-treeA1', -831, -670);
    setLuaSpriteScrollFactor('tree1', 0.6, 0.6);
    scaleObject('tree1', 1.0, 1.0);

    makeLuaSprite('tree2', 'DiscordCity/discordMetro-treeA2', 731, -670);
    setLuaSpriteScrollFactor('tree2', 0.6, 0.6);
    scaleObject('tree2', 1.0, 1.0);

    makeLuaSprite('metro', 'DiscordCity/discordMetro-metroPlace', -1431, -470);
    setLuaSpriteScrollFactor('metro', 0.7, 0.7);
    scaleObject('metro', 0.85, 0.85);

    makeAnimatedLuaSprite('people', 'DiscordCity/people--tweakin', 231, 290);
    addAnimationByPrefix('people', 'people', 'people', 24, false)
    setLuaSpriteScrollFactor('people', 0.7, 0.7);
    scaleObject('people', 0.85, 0.85);

    makeLuaSprite('tree3', 'DiscordCity/discordMetro-treeB1', -1541, -670);
    setLuaSpriteScrollFactor('tree3', 0.85, 0.85);
    scaleObject('tree3', 1.0, 1.0);

    makeLuaSprite('tree4', 'DiscordCity/discordMetro-treeB2', 1131, -670);
    setLuaSpriteScrollFactor('tree4', 0.85, 0.85);
    scaleObject('tree4', 1.0, 1.0);

    makeLuaSprite('ground', 'DiscordCity/discordMetro-ground', -1731, 560);
    setLuaSpriteScrollFactor('ground', 1, 1);
    scaleObject('ground', 1, 1);

    addLuaSprite('sky', false);
    addLuaSprite('back', false);
    addLuaSprite('mid', false);
    addLuaSprite('walls', false);
    addLuaSprite('station', false);
    addLuaSprite('glasswalls', false);
    addLuaSprite('tree1', false);
    addLuaSprite('tree2', false);
    addLuaSprite('metro', false);
    addLuaSprite('people', false);
    addLuaSprite('tree3', false);
    addLuaSprite('tree4', false);
    addLuaSprite('ground', false);
end

function onBeatHit()
    playAnim('people', 'people', false)
end
