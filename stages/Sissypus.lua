local height = 0
local spriteName = "limoSunset" -- replace limoSunset with the name of your sprite

function onCreate()
    makeLuaSprite('mount', 'Ground', 0, 100);
    setLuaSpriteScrollFactor('mount', 1.0, 1.0);
    scaleObject('mount', 1.3, 1.3);

    makeLuaSprite('sky', 'NiceSky3', 0, -2700);
    setLuaSpriteScrollFactor('sky', 1.0, 1.0);
    scaleObject('sky', 1.35, 1.35);
    height = getProperty("sky.height")

    addLuaSprite('sky', false);
    addLuaSprite('mount', false);

    doTweenY("sky1Tween", "sky", height, 337, "linear")

end

