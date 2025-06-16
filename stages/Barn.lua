function onCreate()
    -- background shit

    makeLuaSprite('barn', 'barn', -500, -400);
    setLuaSpriteScrollFactor('barn', 1.0, 1.0);
    scaleObject('barn', 3, 3);

    makeAnimatedLuaSprite('cocks', 'cocks', 330, 270)
    addAnimationByPrefix('cocks', 'cocks', 'parents', 24, false)
    setScrollFactor('cocks', 1, 1);
    scaleObject('cocks', 1.1, 1.1);

    makeAnimatedLuaSprite('pigs', 'pigs', 1200, 340)
    addAnimationByPrefix('pigs', 'pigs', 'pigs', 24, false)
    setScrollFactor('pigs', 1, 1);
    scaleObject('pigs', 0.7, 0.7);

    addLuaSprite('barn', false);
    addLuaSprite('pigs', false);
    addLuaSprite('cocks', false);
    playAnim('pigs', 'pigs', true)
    playAnim('cocks', 'cocks', true)
end

function onBeatHit()
    if curBeat % 2 == 0 then
        playAnim('pigs', 'pigs', true)
        playAnim('cocks', 'cocks', true)
    end
end
