local backroundRandomEX = 
{'AlleyBg',
'antichrisroom',
'barn',
'chrisroom',
'crayroom',
'feddyland',
'ironscave',
'midbg',
'Scimblstage',
'ChrisStuff/Room',
'DiscordCity/discordCity-sky',
'GenericStage/sky',
'Minecraft/nether',
'Minecraft/sunset',
'NeonStage/Luigisky',
'SamZone/SamBG'}

function onCreate()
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
    addLuaSprite('healthbar', false)
    addLuaSprite('timebar', false)

    if flashingLights == true then
        makeLuaSprite('blaxck', '', -500, -500)
        makeGraphic('blaxck', 2920, 2080, '000000')
        setScrollFactor('blaxck', 0, 0)
        setProperty('blaxck.alpha', 0)
        setObjectCamera("blaxck", 'camOther')
        setObjectOrder('blaxck', 1)
        screenCenter("blaxck")

        makeLuaText('yappin', '-= MASSIVE EPILEPSY WARNING =-\n\nThis song contains a lot of flashing images and rapidly changing UI elements. If you have Epilepsy, please go into the settings and disable the "Enable Flashing Lights" button for your own safety.', 900, 0, 0)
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

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'thingietestblacvk' then
        doTweenAlpha('blackflashbye2', 'blaxck', 0, 2, 'QuadOut')
        doTweenAlpha('blackflashbye3', 'yappin', 0, 2, 'QuadOut')
    end
end

function onEvent(name)
    if (name == 'NoteXY' or name == 'CameraRotato') and curStep < 1184 and flashingLights == true then
        loadGraphic('back', "pokemon/back"..getRandomInt(1, 8));
        setProperty('back.velocity.y', getRandomInt(-60, 60, "0"));
        setProperty('back.velocity.x', getRandomInt(-60, 60, "0"));
        scaleObject('back', 6, 6);
    end
end

function onStepHit()
    if curStep == 672 then
        setProperty('camGame.color', 0x85C9FF)
        --doTweenColor("colortweanthing", 'camGame', '0xFF85C9FF', 10.75, 'linear')
    elseif curStep == 952 then
        setProperty('camGame.color', 0xF785FF);
    elseif curStep == 978 then
        setProperty('camGame.color', 0xFF85C6);
    elseif curStep == 978 then
        setProperty('camGame.color', 0xFF8585);
    end
end

function onCreatePost()
    setScrollFactor("dad", 0.5, 0.5)
    setScrollFactor('dadGhost-singLEFT', 0.5, 0.5);
    setScrollFactor('dadGhost-singDOWN', 0.5, 0.5);
    setScrollFactor('dadGhost-singUP', 0.5, 0.5);
    setScrollFactor('dadGhost-singRIGHT', 0.5, 0.5);
end
