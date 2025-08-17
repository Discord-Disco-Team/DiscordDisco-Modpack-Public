luaDebugMode = true;

local curHealthStyle = nil;
local oldHealth = nil;

function onCreatePost()
    -- missesLeftHealth = 10
    -- maxMissesHealth = 15

    if getPropertyFromClass('backend.ClientPrefs', 'data.downScroll') == true then
        BarThingStartY = -115
        BarThingAngle = 180
    else
        BarThingStartY = screenHeight + 10
        BarThingAngle = 0
    end

    makeLuaSprite('iconUseThing', 'heartico', 0, BarThingStartY);
    scaleObject('iconUseThing', 1.7, 1.7);
    setObjectCamera("iconUseThing", "camHUD")
    screenCenter("iconUseThing", "x")
    setProperty('iconUseThing.antialiasing', false)

    makeLuaSprite('barUseThing', 'bar-default', 0, BarThingStartY);
    scaleObject('barUseThing', 1.3, 1.3);
    setObjectCamera("barUseThing", "camHUD")
    screenCenter("barUseThing", "x")
    setProperty('barUseThing.angle', BarThingAngle)

    makeLuaText('barUseText', '0', 100, 0, getProperty('barUseThing.y') + 25);
    setTextSize('barUseText', 40)
    setObjectCamera("barUseText", "camHUD")
    setTextAlignment('barUseText', 'center')
    screenCenter("barUseText", "x")
    setProperty('barUseText.antialiasing', false)

    setProperty('barUseThing.visible', false);
    setProperty('barUseText.visible', false);
    setProperty('iconUseThing.visible', false);

    runHaxeCode([[
        var barUseThing = game.getLuaObject("barUseThing", true);
        var barUseText = game.getLuaObject("barUseText", true);
        var iconUseThing = game.getLuaObject("iconUseThing", true);
        game.uiGroup.insert(game.uiGroup.members.indexOf(game.healthBar) + 1, iconUseThing);
        game.uiGroup.insert(game.uiGroup.members.indexOf(game.healthBar) + 2, barUseThing);
        game.uiGroup.insert(game.uiGroup.members.indexOf(game.healthBar) + 3, barUseText);
    ]]);
end

function _switchHealthStyle(name, time, image, icon)
    if image ~= nil or '' then
        loadGraphic('barUseThing', image)
        scaleObject('barUseThing', 1.3, 1.3);
    end

    if icon ~= nil or '' then
        loadGraphic('iconUseThing', icon)
        scaleObject('iconUseThing', 1.7, 1.7);
    end
    
    if getPropertyFromClass('backend.ClientPrefs', 'data.downScroll') == true then
        BarThingEndY = screenHeight
        BarTextEndY = screenHeight - 45
        BarIconEndY = screenHeight - 115
    else
        BarThingEndY = getProperty('barUseThing.height')
        BarTextEndY = getProperty('barUseThing.height') - 25
        BarIconEndY = getProperty('barUseThing.height') + 95
    end

    if name == "energy" then
        cancelTimer("Thing")
        setProperty('healthBar.enabled', false);
        doTweenColor('healthBarColorTweenLeft1', 'healthBar.leftBar', 'black', time);
        doTweenColor('healthBarColorTweenRight1', 'healthBar.rightBar', 'black', time);

        setProperty('barUseThing.visible', true);
        setProperty('barUseText.visible', true);
        setProperty('iconUseThing.visible', true);

        doTweenY('energyBarComesIn1', 'barUseThing', screenHeight - BarThingEndY, time, 'cubeInOut');
        doTweenY('energyBarTextComesIn1', 'barUseText', screenHeight - BarTextEndY, time, 'cubeInOut');
        doTweenY('energyBarIconComesIn1', 'iconUseThing', screenHeight - BarIconEndY, time, 'cubeInOut');
        oldHealth = getHealth();

        doTweenAlpha('energyBarDontNeedIconP1', 'iconP1', 0, time, 'quartInOut');
        doTweenAlpha('energyBarDontNeedIconP2', 'iconP2', 0, time, 'quartInOut');

    elseif name == "bar" then
        setProperty('healthBar.enabled', true);
        local leftColor = getHealthColor('dad');
        local rightColor = getHealthColor('boyfriend');
        doTweenColor('healthBarColorTweenLeft2', 'healthBar.leftBar', leftColor, time);
        doTweenColor('healthBarColorTweenRight2', 'healthBar.rightBar', rightColor, time);

        doTweenY('energyBarComesIn2', 'barUseThing', BarThingStartY, time, 'cubeInOut');
        doTweenY('energyBarTextsComesIn2', 'barUseText', BarThingStartY + 10, time, 'cubeInOut');
        doTweenY('energyBarIconComesIn2', 'iconUseThing', BarThingStartY, time, 'cubeInOut');

        runTimer("Thing", time)

        doTweenAlpha('normalBarNeedsIconP1', 'iconP1', 1, time, 'quartInOut');
        doTweenAlpha('normalBarNeedsIconP2', 'iconP2', 1, time, 'quartInOut');

        if oldHealth ~= nil then
            setHealth(oldHealth);
            oldHealth = nil;
        end
    end

    curHealthStyle = name
    setOnScripts('curHealthStyle', name);
end

function onUpdate(elapsed)
    if curHealthStyle == 'energy' then
        if getHealth() ~= 1 and HADDIED == false then
            setHealth(1);
        end

        setTextString('barUseText', missesLeftHealth)
    end
end

function onTimerCompleted(tag)
    if tag == "Thing" then
        setProperty('barUseThing.visible', false);
        setProperty('barUseText.visible', false);
        setProperty('iconUseThing.visible', false);
    end
end

function noteMiss(id, noteData, noteType, isSustainNote)
    if curHealthStyle == 'energy' then
        if missesLeftHealth <= 1 then
            missesLeftHealth = 0
            HADDIED = true
            setHealth(0);
        else
            if noteType == 'Iron Notes' then
                missesLeftHealth = missesLeftHealth - 3
            else
                missesLeftHealth = missesLeftHealth - 1
            end
        end

        cancelTween("fadeawayRED")
        setTextColor('barUseText', 'FF8787');
        doTweenColor("fadeawayRED", "barUseText", 'white', 0.2, 'QuadOut')
    end
end

function onSongStart()
    if curHealthStyle == 'energy' then
        if getProperty("healthBar.leftBar.color") ~= "0" then
            setProperty("healthBar.leftBar.color", "FlxColor.BLACK")
        end

        if getProperty("healthBar.rightBar.color") ~= "0" then
            setProperty("healthBar.rightBar.color", "FlxColor.BLACK")
        end
    end
end

runHaxeCode([[
	createGlobalCallback("switchHealthStyle", function(name:String, time:Float, ?image:String, ?icon:String) {
        parentLua.call("_switchHealthStyle", [name, time, image, icon]);
    });
]])

function getHealthColor(char)
    return string.format('%02x%02x%02x', getProperty(char .. '.healthColorArray[0]'),
        getProperty(char .. '.healthColorArray[1]'), getProperty(char .. '.healthColorArray[2]'))
end

