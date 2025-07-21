function onCreate()
    CarX = -1000
    CarY = 300
    CarFlingX = -800
    CarFlingY = -1000

    makeLuaSprite('Carlol', 'TrashCar', CarX, CarY)
    addLuaSprite('Carlol', true)

    makeLuaText('Instructions', 'PRESS SPACE TO PARRY', 0, 450, 550)
    setTextSize('Instructions', 30);

    makeLuaSprite('whitebg', '', 0, 0)
    setScrollFactor('whitebg', 0, 0)
    makeGraphic('whitebg', 3840, 2160, 'ffffff')
    addLuaSprite('whitebg', false)
    setProperty('whitebg.alpha', 0)
    screenCenter('whitebg', 'xy')

    Zoom = getProperty('defaultCamZoom')
    PlayerX = getProperty("boyfriend.x") - 100
    PlayerY = getProperty("boyfriend.y") - 100
end

function onEvent(n, v1, v2)
    if n == 'TrashCarMommentPULLUP' then
        if v1 == "open" then
            cookCheck = false;
            window = true;
            Success = false;

            playSound('Honk', 1)
            addLuaText('Instructions')
            doTweenX('Car', 'Carlol', PlayerX, 1, 'QuadInOut', 2)

        elseif v1 == "close" then
            window = false;
            cookCheck = true;
            removeLuaText('Instructions', false)
        end

        Check = v2
    end
end

function onUpdate()
    if window == true and keyJustPressed('Accept') then
        cancelTween('Car')
        doTweenX('CarZoom', 'Carlol', PlayerX, 0.1, 'QuadInOut')
        setProperty('boyfriend.color', FlxColor('BLACK'))
        setProperty('gf.color', FlxColor('BLACK'))
        setProperty('dad.color', FlxColor('BLACK'))
        setProperty('Carlol.color', FlxColor('RED'))
        setProperty('whitebg.alpha', 1)
        setProperty('defaultCamZoom', 1.5)
        triggerEvent('Camera Follow Pos', PlayerX + 50, PlayerY)
        runTimer('Parry', 0.5)
        removeLuaText('Instructions', false)
        window = false;
        Success = true;
    end

    if botPlay == false and cookCheck == true and Success == false then
        cancelTween('Car')

        if Check == nil or Check == '' then
            playSound('Boom', 0.6)
        end

        doTweenAlpha('Car4', 'Carlol', 0, 1, 'QuadInOut')
        setProperty('health', getProperty('health') - 1);
        runTimer('Reset', 1.5)
        cookCheck = false;
    end

    if botPlay == true and cookCheck == true then
        cancelTween('Car')
        doTweenX('CarZoom', 'Carlol', PlayerX, 0.1, 'QuadInOut')
        setProperty('boyfriend.color', FlxColor('BLACK'))
        setProperty('gf.color', FlxColor('BLACK'))
        setProperty('dad.color', FlxColor('BLACK'))
        setProperty('Carlol.color', FlxColor('RED'))
        setProperty('whitebg.alpha', 1)
        setProperty('defaultCamZoom', 1.5)
        triggerEvent('Camera Follow Pos', PlayerX + 50, PlayerY)
        runTimer('Parry', 0.5)
        removeLuaText('Instructions', false)
        cookCheck = false;
    end
end

function onTimerCompleted(tag)
    if tag == "Parry" then
        playSound('Boom', 0.6)
        triggerEvent('Camera Follow Pos')
        setProperty('defaultCamZoom', Zoom)
        setProperty('whitebg.alpha', 0)
        doTweenColor('Lolsilly', 'boyfriend', 'FFFFFF', 0.5, 'QuadInOut', 2)
        doTweenColor('Lolsilly1', 'gf', 'FFFFFF', 0.5, 'QuadInOut', 2)
        doTweenColor('Lolsilly2', 'dad', 'FFFFFF', 0.5, 'QuadInOut', 2)
        doTweenColor('Lolsilly3', 'Carlol', 'FFFFFF', 0.5, 'QuadInOut', 2)
        doTweenAngle('Car1', 'Carlol', 360, 0.75, 'Linear')
        doTweenX('Car2', 'Carlol', CarFlingX, 0.75, 'Linear')
        doTweenY('Car3', 'Carlol', CarFlingY, 0.75, 'Linear')
        doTweenAlpha('Car4', 'Carlol', 0, 0.75, 'Linear')
        runTimer('Reset', 1.5)
    end

    if tag == "Reset" then
        removeLuaSprite('Carlol')
    end
end
