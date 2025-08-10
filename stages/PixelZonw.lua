local backroundRandomEX = {'AlleyBg', 'antichrisroom', 'barn', 'chrisroom', 'crayroom', 'feddyland', 'ironscave',
                           'midbg', 'Scimblstage', 'ChrisStuff/Room', 'DiscordCity/discordCity-sky', 'GenericStage/sky',
                           'Minecraft/nether', 'Minecraft/sunset', 'NeonStage/Luigisky', 'SamZone/SamBG'}

local barX = 968
local barY = 800
local barWidth = 390
local barHeight = 30
local lastHealth = -1
local barAltX = 100
local barAltY = 250
local barAltWidth = 352
local barAltHeight = 30
local lastTime = -1

function onCreate()
    makeLuaSprite('customHealthBarBG', '', barX, barY)
    makeGraphic('customHealthBarBG', barWidth, barHeight, '306850')
    setObjectCamera('customHealthBarBG', 'camGame')
    setScrollFactor('customHealthBarBG', 0.75, 0.75);

    makeLuaSprite('customHealthBarFG', '', barX, barY)
    makeGraphic('customHealthBarFG', barWidth, barHeight, 'e0f8cf')
    setObjectCamera('customHealthBarFG', 'camGame')
    setScrollFactor('customHealthBarFG', 0.75, 0.75);

    makeLuaSprite('customTimeBarBG', '', barAltX, barAltY)
    makeGraphic('customTimeBarBG', barAltWidth, barAltHeight, '306850')
    setObjectCamera('customTimeBarBG', 'camGame')
    setScrollFactor('customTimeBarBG', 0.75, 0.75);

    makeLuaSprite('customTimeBarFG', '', barAltX, barAltY)
    makeGraphic('customTimeBarFG', barAltWidth, barAltHeight, 'e0f8cf')
    setObjectCamera('customTimeBarFG', 'camGame')
    setScrollFactor('customTimeBarFG', 0.75, 0.75);

    createInstance('back', 'flixel.addons.display.FlxBackdrop', {nil, 17});
    loadGraphic('back', 'pokemon/back1');
    scaleObject('back', 6, 6);
    setProperty('back.velocity.y', 21);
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
    addLuaSprite('customHealthBarBG')
    addLuaSprite('customHealthBarFG')
    addLuaSprite('healthbar', false)
    addLuaSprite('customTimeBarBG')
    addLuaSprite('customTimeBarFG')
    addLuaSprite('timebar', false)

    if flashingLights == true then
        makeLuaSprite('blaxck', '', -500, -500)
        makeGraphic('blaxck', 2920, 2080, '000000')
        setScrollFactor('blaxck', 0, 0)
        setProperty('blaxck.alpha', 0)
        setObjectCamera("blaxck", 'camOther')
        setObjectOrder('blaxck', 1)
        screenCenter("blaxck")

        makeLuaText('yappin',
            '-= EXTREME EPILEPSY WARNING =-\n\nThis song contains a lot of flashing images and rapidly changing UI elements. If you have Epilepsy, please go into the settings and disable the "Enable Flashing Lights" button for your own safety.',
            900, 0, 0)
        setTextFont('yappin', 'vcr.ttf')
        setTextColor('yappin', '0xffffff')
        setTextSize('yappin', 40)
        setTextAlignment('yappin', 'center')
        setProperty('yappin.alpha', 0)
        setObjectCamera("yappin", 'camOther')
        setObjectOrder('yappin', 2)
        screenCenter("yappin")
        runTimer('thingietestblacvk', 16)

        addLuaSprite('blaxck', true)
        addLuaText('yappin')

        doTweenAlpha('blackflashbye', 'blaxck', 0.5, 2, 'QuadIn')
        doTweenAlpha('blackflashbye1', 'yappin', 1, 2, 'QuadIn')
    end
end

function onCreatePost()
    if difficultyName == "Basic" then
        for _, obj in ipairs({'scoreTxt', 'timeBar', 'timeBarBG', 'timeTxt', 'healthBar', 'healthBarBG'}) do
            if getProperty(obj .. '.visible') ~= nil then
                setProperty(obj .. '.visible', false)
            end
        end
    end

    for _, obj in ipairs({'iconP1', 'iconP2'}) do
        if getProperty(obj .. '.visible') ~= nil then
            setProperty(obj .. '.visible', false)
        end
    end

    setScrollFactor("dad", 0.5, 0.5)
    setScrollFactor('dadGhost-singLEFT', 0.5, 0.5);
    setScrollFactor('dadGhost-singDOWN', 0.5, 0.5);
    setScrollFactor('dadGhost-singUP', 0.5, 0.5);
    setScrollFactor('dadGhost-singRIGHT', 0.5, 0.5);
end

function lerpColor(color1, color2, t)
    local function hexToRGB(hex)
        hex = hex:gsub("#", "")
        return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
    end
    local function rgbToHex(r, g, b)
        return string.format("%02X%02X%02X", r, g, b)
    end

    local r1, g1, b1 = hexToRGB(color1)
    local r2, g2, b2 = hexToRGB(color2)
    local r = math.floor(r1 + (r2 - r1) * t)
    local g = math.floor(g1 + (g2 - g1) * t)
    local b = math.floor(b1 + (b2 - b1) * t)
    return rgbToHex(r, g, b)
end

function onUpdatePost(elapsed)
    local health = (getProperty('health') / 2)
    if health ~= lastHealth then
        doTweenX('healthBarTween', 'customHealthBarFG.scale', health, 0.2, 'linear')
        lastHealth = health
    end

    local time = (getProperty('songPercent'))
    if time ~= lastTime then
        doTweenX('TimeBarTween', 'customTimeBarFG.scale', time, 0.2, 'linear')
        lastTime = time
    end

    setProperty('customHealthBarFG.origin.x', 0)
    setProperty('customHealthBarFG.x', barX)

    setProperty('customTimeBarFG.origin.x', 0)
    setProperty('customTimeBarFG.x', barAltX)

    local baseColor = "e0f8cf"

    if health > 0.25 then
        local t = (health - 0.5) * 2 -- normaliza 0 a 1
        local color = lerpColor(baseColor, "e0f8cf", t)
        setProperty('customHealthBarFG.color', tonumber("0x" .. color))
    else
        local t = health * 2
        local color = lerpColor("FF0000", baseColor, t)
        setProperty('customHealthBarFG.color', tonumber("0x" .. color))
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'thingietestblacvk' then
        doTweenAlpha('blackflashbye2', 'blaxck', 0, 2, 'QuadOut')
        doTweenAlpha('blackflashbye3', 'yappin', 0, 2, 'QuadOut')
    end
end

function onEvent(name)
    if (name == 'NoteXY' or name == 'CameraRotato') and curStep < 1184 and flashingLights == true then
        loadGraphic('back', "pokemon/back" .. getRandomInt(1, 8));
        setProperty('back.velocity.y', getRandomInt(-60, 60, "0"));
        setProperty('back.velocity.x', getRandomInt(-60, 60, "0"));
        scaleObject('back', 6, 6);
    end
end

function onStepHit()
    if curStep == 672 then
        setProperty('camGame.color', 0x85C9FF)
        setProperty('camHUD.color', 0x85C9FF)
    elseif curStep == 952 then
        setProperty('camGame.color', 0xF785FF);
        setProperty('camHUD.color', 0xF785FF);
    elseif curStep == 978 then
        setProperty('camGame.color', 0xFF85C6);
        setProperty('camHUD.color', 0xFF85C6);
    elseif curStep == 978 then
        setProperty('camGame.color', 0xFF8585);
        setProperty('camHUD.color', 0xFF8585);
    end
end
