function onCreate()
    addHaxeLibrary('FlxBackdrop', 'flixel.addons.display');

    makeLuaSprite('back', 'pokemon/back', -300, -100)
    scaleObject('back', 7, 7)
    updateHitbox('back')
    setLuaSpriteScrollFactor('back', 0, 0);
    setProperty('back.antialiasing', false)

    makeLuaSprite('floor1', 'pokemon/floor', 500, -100)
    scaleObject('floor1', 6, 6)
    updateHitbox('floor1')
    setLuaSpriteScrollFactor('floor1', 0.5, 0.5);
    setProperty('floor1.antialiasing', false)
    
    makeLuaSprite('healthbar', 'pokemon/healthbar', -100, 50)
    scaleObject('healthbar', 6, 6)
    updateHitbox('healthbar')
    setLuaSpriteScrollFactor('healthbar', 0.75, 0.75);
    setProperty('healthbar.antialiasing', false)

    makeLuaSprite('timebar', 'pokemon/timebar', -100, 100)
    scaleObject('timebar', 6, 6)
    updateHitbox('timebar')
    setLuaSpriteScrollFactor('timebar', 0.75, 0.75);
    setProperty('timebar.antialiasing', false)

    addLuaSprite('back', false)
    addLuaSprite('floor1', false)
    addLuaSprite('healthbar', false)
    addLuaSprite('timebar', false)
end

function onCreatePost()
    setScrollFactor("dad", 0.5, 0.5)
    setLuaSpriteScrollFactor('dadGhost-singLEFT', 0.5, 0.5);
    setLuaSpriteScrollFactor('dadGhost-singDOWN', 0.5, 0.5);
    setLuaSpriteScrollFactor('dadGhost-singUP', 0.5, 0.5);
    setLuaSpriteScrollFactor('dadGhost-singRIGHT', 0.5, 0.5);
end
