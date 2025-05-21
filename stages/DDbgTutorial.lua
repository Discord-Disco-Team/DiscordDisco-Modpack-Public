function onCreatePost()

    makeLuaSprite('sky', 'DiscordCity/discordCity-sky', -641, -322);
    setLuaSpriteScrollFactor('sky', 0, 0);
    scaleObject('sky', 0.7, 0.7);

    makeLuaSprite('back', 'DiscordCity/discordCity-back', -877, 237);
    setLuaSpriteScrollFactor('back', 0.05, 0.05);
    scaleObject('back', 0.9, 0.9);

    makeLuaSprite('mid', 'DiscordCity/discordCity-mid', -831, 370);
    setLuaSpriteScrollFactor('mid', 0.15, 0.15);
    scaleObject('mid', 1.0, 1.0);

    makeLuaSprite("stage", "GenericStage/stage", -780, -410)
    scaleObject("stage", 2.6, 2.6)
    setScrollFactor("stage", 1, 1)

    makeLuaSprite('backfake', 'stageback', -111, -170);
    setLuaSpriteScrollFactor('backfake', 1, 1);
    scaleObject('backfake', 1.4, 1.4);

    makeLuaSprite('curtain', 'stagecurtains', -111, -170);
    setLuaSpriteScrollFactor('curtain', 1, 1);
    scaleObject('curtain', 1.4, 1.4);

    makeLuaSprite('stagefake', 'stagefront', -111, 870);
    setLuaSpriteScrollFactor('stagefake', 1, 1);
    scaleObject('stagefake', 1.4, 1.4);

    addLuaSprite("sky", false)
    addLuaSprite("back", false)
    addLuaSprite("mid", false)
    addLuaSprite("stage", false)
    addLuaSprite("backfake", false)
    addLuaSprite("curtain", true)
    addLuaSprite("stagefake", false)

    triggerEvent('Change Character', 'dad', 'gf')
    setScrollFactor("dad", 1, 1)

    setProperty("boyfriend.x", 1800)
    setProperty("boyfriend.y", 750)
    setProperty("dad.x", 1244)
    setProperty("dad.y", 400)
end

function onStepHit()
    if curStep == 127 then
        triggerEvent('Change Character', 'bf', 'bf-tutorial')
        triggerEvent('Change Character', 'dad', 'gf-tutorial')
        triggerEvent('Set Cam Zoom', '0.6')

        setProperty("boyfriend.x", 2045)
        setProperty("boyfriend.y", 850)
        setProperty("dad.x", 844)
        setProperty("dad.y", 450)
        setScrollFactor("dad", 1, 1)

        removeLuaSprite("backfake")
        removeLuaSprite("curtain")
        removeLuaSprite("stagefake")
    end
end
