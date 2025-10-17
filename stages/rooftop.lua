function onCreatePost()
    dady = getProperty('dad.y')
    bfy = getProperty('boyfriend.y')
    gfy = getProperty('gf.y')

    makeLuaSprite('sky', 'Climactic/sky', -800, -500);
    setLuaSpriteScrollFactor('sky', 0, 0);
    scaleObject('sky', 2.25, 2.25);

    makeLuaSprite('gradient', 'Climactic/gradient', -720, -800);
    setLuaSpriteScrollFactor('gradient', 0.1, 0.1);
    scaleObject('gradient', 2.3, 2);

    makeLuaSprite('sun', 'Climactic/sun', -700, -500);
    setLuaSpriteScrollFactor('sun', 0.12, 0.12);
    scaleObject('sun', 2, 2);

    makeLuaSprite('water', 'Climactic/water', -700, -500);
    setLuaSpriteScrollFactor('water', 0.12, 0.12);
    scaleObject('water', 2, 2);

    makeLuaSprite('ground', 'Climactic/ground', -600, -400);
    setLuaSpriteScrollFactor('ground', 0.15, 0.15);
    scaleObject('ground', 2, 2);

    makeLuaSprite('moutain', 'Climactic/moutain', -800, -400);
    setLuaSpriteScrollFactor('moutain', 0.15, 0.15);
    scaleObject('moutain', 2, 2);

    makeLuaSprite("cityback", "Climactic/city", -900, -350)
    setScrollFactor("cityback", 0.15, 0.45)
    scaleObject("cityback", 2, 2)
    setProperty('cityback.color', "40EFDEFC")

    makeLuaSprite("citymid", "Climactic/city", -420, -320)
    setScrollFactor("citymid", 0.2, 0.47)
    scaleObject("citymid", 2, 2)
    setProperty('citymid.color', "20560a80")
    setProperty('citymid.flipX', true)

    makeLuaSprite('city', 'Climactic/city', -600, -200);
    setLuaSpriteScrollFactor('city', 0.25, 0.5);
    scaleObject('city', 2, 2);

    makeLuaSprite('building', 'Climactic/building', -1000, -500);
    setLuaSpriteScrollFactor('building', 1, 1);
    scaleObject('building', 2.5, 2.5);

    addLuaSprite("sky", false)
    addLuaSprite("gradient", false)
    addLuaSprite("sun", false)
    addLuaSprite("water", false)
    addLuaSprite("ground", false)
    addLuaSprite("moutain", false)
    addLuaSprite("cityback", false)
    addLuaSprite("citymid", false)
    addLuaSprite("city", false)
    addLuaSprite("building", false)
end

function onStepHit()
    if curStep == 368 then
        triggerEvent("Camera Follow Pos", 550, 600)
        setProperty("defaultCamZoom", 0.65)
    elseif curStep == 384 then
        fadeAway()
    elseif curStep == 1392 then
        triggerEvent("Camera Follow Pos", 550, 600)
        setProperty("defaultCamZoom", 0.65)
    elseif curStep == 1408 then
        fadeBackIn()
    end
end

function fadeAway()
    doTweenY("1", "gradient", -200, 2, "ExpoInOut")
    doTweenY("3", "sun", 100, 2, "ExpoInOut")
    doTweenY("5", "water", 100, 2, "ExpoInOut")
    doTweenY("A", "ground", 200, 2, "ExpoInOut")
    doTweenY("C", "moutain", 200, 2, "ExpoInOut")
    doTweenY("7", "cityback", 400, 2, "ExpoInOut")
    doTweenY("9", "citymid", 450, 2, "ExpoInOut")
    doTweenY("11", "city", 500, 2, "ExpoInOut")
    doTweenY("E", "building", 500, 2, "ExpoInOut")
    doTweenY("G", "boyfriend", 1500, 2, "ExpoInOut")
    doTweenY("b", "gf", 1500, 2, "ExpoInOut")
    doTweenY("Z", "dad", 1500, 2, "ExpoInOut")
    runTimer("tweenPlayerD", 1)
    doTweenZoom('testZoomTween', 'camGame', 0.5, 2, 'ExpoInOut')
    setProperty("defaultCamZoom", 0.5)
end

function onTimerCompleted(tag)
    if tag == "tweenPlayerD" then
        cancelTween("boyfriend")
        cancelTween("dad")
        cancelTween("gf")
        doTweenY("G", "boyfriend", bfy, 0.5, "ExpoInOut")
        doTweenY("b", "gf", gfy, 0.5, "ExpoInOut")
        doTweenY("Z", "dad", dady, 0.5, "ExpoInOut")
        runTimer("cam", 0.1)
    elseif tag == "cam" then
        triggerEvent("Camera Follow Pos", '', '')
    end
end

function fadeBackIn()
    doTweenY("1", "gradient", -800, 2, "ExpoOut")
    doTweenY("3", "sun", -500, 2, "ExpoOut")
    doTweenY("5", "water", -500, 2, "ExpoOut")
    doTweenY("A", "ground", -400, 2, "ExpoOut")
    doTweenY("C", "moutain", -400, 2, "ExpoOut")
    doTweenY("7", "cityback", -350, 2, "ExpoOut")
    doTweenY("9", "citymid", -320, 2, "ExpoOut")
    doTweenY("11", "city", -200, 2, "ExpoOut")
    doTweenY("E", "building", -500, 2, "ExpoOut")
    doTweenZoom('testZoomTween', 'camGame', 0.7, 2, 'ExpoOut')
    setProperty("defaultCamZoom", 0.7)
    runTimer("cam", 0.1)
end
