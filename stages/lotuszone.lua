function onCreate()
    makeLuaSprite("sky", "lotus/lotusky", -180, -120)
    scaleObject("sky", 1, 1)
    setScrollFactor("sky", 0.2, 0.2)

    makeLuaSprite("cityback", "lotus/cities", -280, -200)
    scaleObject("cityback", 1, 1)
    setScrollFactor("cityback", 0.7, 0.7)
    setProperty('cityback.flipX', true)
    setProperty('cityback.color', "80560a80")

    makeLuaSprite("city", "lotus/cities", -280, -120)
    scaleObject("city", 1, 1)
    setScrollFactor("city", 0.8, 0.8)

    makeLuaSprite("stage", "lotus/foreground", -180, -120)
    scaleObject("stage", 1, 1)
    setScrollFactor("stage", 1, 1)

    makeLuaSprite("sky2base", "lotus/barfsky", -280, -320)
    scaleObject("sky2base", 1, 1)
    setScrollFactor("sky2base", 0, 0)

    if flashingLights == true then
        makeLuaSprite("sky2", "lotus/barfsky", -280, -420)
        scaleObject("sky2", 2, 2)
        setScrollFactor("sky2", 0, 0)

        makeLuaSprite("sky2again", "lotus/barfsky", -3080, -420)
        scaleObject("sky2again", 2, 2)
        setScrollFactor("sky2again", 0, 0)
    end

    makeLuaSprite("city2", "lotus/city", -280, -120)
    scaleObject("city2", 1, 1)
    setScrollFactor("city2", 0.8, 0.8)

    makeLuaSprite("stage2", "lotus/room", -180, -120)
    scaleObject("stage2", 1, 1)
    setScrollFactor("stage2", 1, 1)

    addLuaSprite("sky", false)
    addLuaSprite("cityback", false)
    addLuaSprite("city", false)
    addLuaSprite("stage", false)
end

function onStepHit()
    if curStep == 1168 then
        addLuaSprite("sky2base", false)
        if flashingLights == true then
            addLuaSprite("sky2", false)
            addLuaSprite("sky2again", false)
            doTweenAngle("sky2speen", "sky2", 10000, 200)
            doTweenAngle("sky2speenlol", "sky2again", -10000, 200)
        end

        addLuaSprite("city2", false)
        addLuaSprite("stage2", false)

        doTweenY("citytween", "city2", 0, 0.3, "QuadOut")

        removeLuaSprite("sky", false)
        removeLuaSprite("cityback", false)
        removeLuaSprite("city", false)
        removeLuaSprite("stage", false)
    end

    if curStep == 1696 then
        Checker1 = true
        Checker2 = true
    end

    if curStep == 1824 then
        Checker1 = false
        setProperty('camGame.angle', 0)
        setProperty("camGame.zoom", 0.7)
    end

    if curStep == 1952 then
        Checker2 = false
        setProperty('camGame.angle', getRandomInt(0, 360))
        doTweenAngle('turn', 'camGame', 0, 4, 'expoOut')
    end

    if curStep == 2220 then
        cancelTween('sky2')
        cancelTween('sky2again')
    end

    if curStep == 2224 then
        addLuaSprite("sky", false)
        addLuaSprite("cityback", false)
        addLuaSprite("city", false)
        addLuaSprite("stage", false)

        removeLuaSprite("sky2base", true)
        removeLuaSprite("city2", true)
        removeLuaSprite("stage2", true)
    end
end

function onBeatHit()
    if Checker1 == true and flashingLights == true then
        setProperty('camGame.angle', getRandomInt(0, 360))
        setProperty("camGame.zoom", getRandomFloat(0.3, 1))
    end

    if Checker2 == true and flashingLights == true then
    end
end

function onTweenCompleted(tag)
    if curStep < 2220 then
        if tag == "citytween" then
            doTweenY("citytweenrenew", "city2", -80, 0.3, "QuadOut")
        end

        if tag == "citytweenrenew" then
            doTweenY("citytween", "city2", 0, 0.5, "QuadOut")
        end
    end
end
