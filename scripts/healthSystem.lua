luaDebugMode = true;

local curHealthStyle = nil;
local oldHealth = nil;

function onCreatePost()
    --missesLeftHealth = 10
    --maxMissesHealth = 15

    makeLuaSprite('barUseThing', 'bar-default', 0, screenHeight + 10);
    scaleObject('barUseThing', 1.3, 1.3);
    setObjectCamera("barUseThing", "camHUD")
    screenCenter("barUseThing", "x")

    makeLuaText('barUseText', '0', 100, 0, getProperty('barUseThing.y') + 25);
    setTextSize('barUseText', 40)
    setObjectCamera("barUseText", "camHUD")
    setTextAlignment('barUseText', 'center')
    screenCenter("barUseText", "x")
    setProperty('barUseText.antialiasing', false)

    runHaxeCode([[
        var barUseThing = game.getLuaObject("barUseThing", true);
        var barUseText = game.getLuaObject("barUseText", true);
        game.uiGroup.insert(game.uiGroup.members.indexOf(game.healthBar) + 1, barUseThing);
        game.uiGroup.insert(game.uiGroup.members.indexOf(game.healthBar) + 2, barUseText);
    ]]);
end

function _switchHealthStyle(name, time, image)

    if name == "energy" then
        setProperty('healthBar.enabled', false);
        doTweenColor('healthBarColorTweenLeft1', 'healthBar.leftBar', 'black', time);
        doTweenColor('healthBarColorTweenRight1', 'healthBar.rightBar', 'black', time);

        doTweenY('energyBarComesIn1', 'barUseThing', screenHeight - getProperty('barUseThing.height'), time, 'cubeInOut');
        doTweenY('energyBarTextComesIn1', 'barUseText', screenHeight - getProperty('barUseThing.height') + 25, time,
            'cubeInOut');
        oldHealth = getHealth();

        doTweenAlpha('energyBarDontNeedIconP1', 'iconP1', 0, time, 'quartInOut');
        doTweenAlpha('energyBarDontNeedIconP2', 'iconP2', 0, time, 'quartInOut');

    elseif name == "bar" then
        setProperty('healthBar.enabled', true);
        local leftColor = getHealthColor('dad');
        local rightColor = getHealthColor('boyfriend');
        doTweenColor('healthBarColorTweenLeft2', 'healthBar.leftBar', leftColor, time);
        doTweenColor('healthBarColorTweenRight2', 'healthBar.rightBar', rightColor, time);

        doTweenY('energyBarComesIn2', 'barUseThing', screenHeight + 10, time, 'cubeInOut');
        doTweenY('energyBarTextsComesIn2', 'barUseText', screenHeight + 20, time, 'cubeInOut');

        doTweenAlpha('normalBarNeedsIconP1', 'iconP1', 1, time, 'quartInOut');
        doTweenAlpha('normalBarNeedsIconP2', 'iconP2', 1, time, 'quartInOut');

        if oldHealth ~= nil then
            setHealth(oldHealth);
            oldHealth = nil;
        end
    end

    curHealthStyle = name;
    debugPrint('im being called, so crazy');
end

function onUpdate(elapsed)
    if curHealthStyle == 'energy' then
        if getHealth() ~= 1 and HADDIED == false then
        setHealth(1);
        end

        if getProperty("healthBar.leftBar.color") ~= "0" then
        setProperty("healthBar.leftBar.color", "FlxColor.BLACK")
        end

        if getProperty("healthBar.rightBar.color") ~= "0" then
        setProperty("healthBar.rightBar.color", "FlxColor.BLACK")
        end

        setTextString('barUseText', missesLeftHealth)
    end
end

function noteMiss()
    if curHealthStyle == 'energy' then
        if missesLeftHealth <= 1 then
            missesLeftHealth = 0
            HADDIED = true
            setHealth(0);
        else
            missesLeftHealth = missesLeftHealth - 1
        end

        cancelTween("fadeawayRED")
        setProperty('barUseText.color', '0xFF8787')
        doTweenColor("fadeawayRED", "barUseText", 'white', 0.2, 'QuadOut')
    end
end

runHaxeCode([[
	createGlobalCallback("switchHealthStyle", function(name:String, time:Float, ?image:String) {
        parentLua.call("_switchHealthStyle", [name, time, image]);
    });
]])

function getHealthColor(char)
    return string.format('%02x%02x%02x', getProperty(char .. '.healthColorArray[0]'),
        getProperty(char .. '.healthColorArray[1]'), getProperty(char .. '.healthColorArray[2]'))
end

