function onCreate()
    createInstance('back', 'flixel.addons.display.FlxBackdrop', {nil, 17});
    loadGraphic('back', 'pokemon/back');
    scaleObject('back', 6, 6);
    setProperty('back.velocity.y', 41);
    setScrollFactor('back', 0, 0);
    setProperty('back.antialiasing', false)

    makeLuaSprite('floor1', 'pokemon/floor', 500, -100)
    scaleObject('floor1', 6, 6)
    setScrollFactor('floor1', 0.5, 0.5);
    setProperty('floor1.antialiasing', false)

    makeLuaSprite('healthbar', 'pokemon/healthbar', -100, 50)
    scaleObject('healthbar', 6, 6)
    setScrollFactor('healthbar', 0.75, 0.75);
    setProperty('healthbar.antialiasing', false)

    makeLuaSprite('timebar', 'pokemon/timebar', -100, 100)
    scaleObject('timebar', 6, 6)
    setScrollFactor('timebar', 0.75, 0.75);
    setProperty('timebar.antialiasing', false)

    addLuaSprite('back', false)
    addLuaSprite('floor1', false)
    addLuaSprite('healthbar', false)
    addLuaSprite('timebar', false)
end

function onCreatePost()
    setScrollFactor("dad", 0.5, 0.5)
    setScrollFactor('dadGhost-singLEFT', 0.5, 0.5);
    setScrollFactor('dadGhost-singDOWN', 0.5, 0.5);
    setScrollFactor('dadGhost-singUP', 0.5, 0.5);
    setScrollFactor('dadGhost-singRIGHT', 0.5, 0.5);
end
