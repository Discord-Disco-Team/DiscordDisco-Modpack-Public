luaDebugMode = true;

local curHealthStyle = nil;
local oldHealth = nil;

function _switchHealthStyle(name, time)

    if name == "energy" then
        setProperty('healthBar.enabled', false);
        doTweenColor('healthBarColorTweenLeft', 'healthBar.leftBar', 'black', time);
        doTweenColor('healthBarColorTweenRight', 'healthBar.rightBar', 'black', time);

        doTweenY('energyBarComesIn', 'barUseThing', screenHeight - getProperty('barUseThing.height'), time, 'cubeInOut');
        doTweenY('energyBarTextComesIn', 'barUseText', screenHeight - getProperty('barUseThing.height') + 15, time,
            'cubeInOut');
        oldHealth = getHealth();

        doTweenAlpha('energyBarDontNeedIconP1', 'iconP1', 0, time, 'quartInOut');
        doTweenAlpha('energyBarDontNeedIconP2', 'iconP2', 0, time, 'quartInOut');

    elseif name == "bar" then
        setProperty('healthBar.enabled', true);
        local leftColor = getHealthColor('dad');
        local rightColor = getHealthColor('boyfriend');
        doTweenColor('healthBarColorTweenLeft', 'healthBar.leftBar', leftColor, time);
        doTweenColor('healthBarColorTweenRight', 'healthBar.rightBar', rightColor, time);

        doTweenY('energyBarComesIn', 'barUseThing', screenHeight + 10, time, 'cubeInOut');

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
function onCreatePost()
    makeLuaSprite('barUseThing', 'bar-default', 0, screenHeight + 10);
    scaleObject('barUseThing', 1.3, 1.3);
    setObjectCamera("barUseThing", "camHUD")
    screenCenter("barUseThing", "x")

    makeLuaText('barUseText', '55', getProperty('barUseThing.width'), 0, getProperty('barUseThing.y') + 15);

    runHaxeCode([[
        var barUseThing = game.getLuaObject("barUseThing", true);
        var barUseText = game.getLuaObject("barUseThing", true);
        game.uiGroup.insert(game.uiGroup.members.indexOf(game.healthBar) + 1, barUseThing);
        game.uiGroup.insert(game.uiGroup.members.indexOf(game.healthBar) + 1, barUseText);
    ]]);

    switchHealthStyle('energy', 0.01);
end

function onUpdate(elapsed)
    if curHealthStyle == 'energy' and getHealth() ~= 1 then
        setHealth(1);
    end
end

function onSectionHit()
    -- switchHealthStyle(curSection % 2 == 0 and 'bar' or 'energy', 0.5);
end

runHaxeCode([[
	createGlobalCallback("switchHealthStyle", function(name:String, time:Float) {
        parentLua.call("_switchHealthStyle", [name, time]);
    });
]])

function getHealthColor(char)
    return string.format('%02x%02x%02x', getProperty(char .. '.healthColorArray[0]'),
        getProperty(char .. '.healthColorArray[1]'), getProperty(char .. '.healthColorArray[2]'))
end

