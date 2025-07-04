function onCreatePost()

    makeLuaSprite('sky', 'DiscordCity/discordCity-sky', -1041, -622);
    setLuaSpriteScrollFactor('sky', 0, 0);
    scaleObject('sky', 1, 1);

    makeLuaSprite('backbg', 'DiscordCity/discordCity-back', -977, -37);
    setLuaSpriteScrollFactor('backbg', 0.05, 0.05);
    scaleObject('backbg', 0.9, 0.9);

    makeLuaSprite('mid', 'DiscordCity/discordCity-mid', -1031, 570);
    setLuaSpriteScrollFactor('mid', 0.15, 0.15);
    scaleObject('mid', 1.1, 1.1);

    makeLuaSprite("stage", "GenericStage/stage", -780, -520)
    scaleObject("stage", 2.6, 2.6)
    setScrollFactor("stage", 1, 1)

    makeLuaText('fix-lore', 'this is peak btw', 0, 550, 600);
    setTextSize('fix-lore', 50);
    setObjectCamera('fix-lore', 'camGame');
    setScrollFactor("fix-lore", 1, 1)
    addLuaSprite('fix-lore');

    makeAnimatedLuaSprite('back', 'GenericStage/back', -740, -460)
    addAnimationByPrefix('back', 'back', 'back', 24, false)
    scaleObject("back", 2.5, 2.5)
    setScrollFactor("back", 1, 1)

    makeAnimatedLuaSprite('front', 'GenericStage/front', -740, -490)
    addAnimationByPrefix('front', 'idle', 'front', 24, false)
    scaleObject("front", 2.5, 2.5)
    setScrollFactor("front", 1, 1)

    makeLuaSprite("meter", "GOONMETER", -960, -560)
    scaleObject("meter", 2.5, 2.6)
    setScrollFactor("meter", 0, 0)
    setProperty("meter.alpha", 0)

    addLuaSprite("meter", true)
    addLuaSprite("sky", false)
    addLuaSprite("backbg", false)
    addLuaSprite("mid", false)
    addLuaSprite("back", false)
    addLuaSprite("stage", false)
    addLuaSprite("front", true)
end

function onStepHit()
    if songPath == "bonetastic" then
        if curStep == 1 then
            removeLuaSprite("front", false)
            doTweenAlpha("exit", "meter", 1, 3, "expoOut")
        end

        if curStep == 124 then
            setProperty("meter.alpha", 0)
            addLuaSprite("front", true)
        end
    end
end

function onBeatHit()
    playAnim('back', 'back', false)
    playAnim('front', 'idle', false)
end
