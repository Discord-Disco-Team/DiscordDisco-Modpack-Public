local currentBarPorcent = 0.5

function onStepHit()
    if curStep == 896 then
        makeLuaSprite('FearBarImage', 'fearbar', screenWidth + 50, 100)
        scaleObject('FearBarImage', 1.2, 1.1)
        setObjectCamera('FearBarImage', 'hud')
        addLuaSprite('FearBarImage', true)

        makeLuaSprite('FearBarBg', 'fearbarBG', screenWidth + 50, getProperty('FearBarImage.y'))
        setObjectCamera('FearBarBg', 'hud')
        scaleObject('FearBarBg', 0.82, 1.1)
        addLuaSprite('FearBarBg', false)

        makeLuaSprite('FearBarBar', '', screenWidth + 50, getProperty('FearBarImage.y'))
        setObjectCamera('FearBarBar', 'hud')
        makeGraphic('FearBarBar', getProperty('FearBarBg.width') / 2, getProperty('FearBarBg.height'), 'FFFFFF')

        addLuaSprite('FearBarBar', false)
        doTweenY('fear1', 'FearBarBg', (screenWidth - 80) + 15, 0.6,'cubeInOut');
        doTweenY('fear2', 'FearBarBar', (screenWidth - 80) + 20, 0.6,'cubeInOut');
        doTweenY('fear3', 'FearBarImage', screenWidth - 80, 0.6,'cubeInOut');
    elseif curStep == 1024 then
        removeLuaSprite('FearBarImage')
        removeLuaSprite('FearBarBg')
        removeLuaSprite('FearBarBar')
    end
end

function onUpdate()
    if curStep >= 896 and curStep < 1024 then
        health = getProperty('health')

        if keyJustPressed('accept') then
            if currentBarPorcent >= 0.965 then
                setProperty('health', health - 500);
            else
                currentBarPorcent = currentBarPorcent + 0.025
            end
        end

        if steelSoulMode == true then
            currentBarPorcent = currentBarPorcent - 0.0004
        else
            currentBarPorcent = currentBarPorcent - 0.0002
        end

        if currentBarPorcent > 1 then
            currentBarPorcent = 1
        end

        if currentBarPorcent <= 0 then
            currentBarPorcent = 0
            setGraphicSize('FearBarBar', getProperty('FearBarBg.width') / 1.8 * getProperty('FearBarBg.scale.x'), 0)
            setProperty('FearBarBar.visible', false)
        else
            setProperty('FearBarBar.visible', true)
        end

        if currentBarPorcent == 0 then
            setGraphicSize('FearBarBar', getProperty('FearBarBg.width') / 1.8 * getProperty('FearBarBg.scale.x'), 0)
        else
            setGraphicSize('FearBarBar', getProperty('FearBarBg.width') / 1.8 * getProperty('FearBarBg.scale.x'),
                getProperty('FearBarBg.height') / 1.132 * currentBarPorcent)
        end

        if currentBarPorcent == 0 then
            setProperty('health', health - 500);
        end

        setProperty('FearBarBar.x', getProperty('FearBarBg.x') + 20)
        setProperty('FearBarBar.x', getProperty('FearBarBg.x') + 20)
        setProperty('FearBarBar.y', getProperty('FearBarImage.y') + 305 - getProperty('FearBarBar.height'))
    end
end
