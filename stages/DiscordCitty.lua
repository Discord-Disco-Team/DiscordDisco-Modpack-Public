function onCreate()
    -- background shit

    makeLuaSprite('sky', 'DiscordCity/discordCity-sky', -941, -522);
    setLuaSpriteScrollFactor('sky', 0, 0);
    scaleObject('sky', 0.7, 0.7);

    makeLuaSprite('back', 'DiscordCity/discordCity-back', -1177, -137);
    setLuaSpriteScrollFactor('back', 0.15, 0.15);
    scaleObject('back', 0.9, 0.9);

    makeLuaSprite('mid', 'DiscordCity/discordCity-mid', -1131, -270);
    setLuaSpriteScrollFactor('mid', 0.3, 0.3);
    scaleObject('mid', 1.0, 1.0);

    makeLuaSprite('window', 'DiscordCity/discordCity-window', -59, 94);
    setLuaSpriteScrollFactor('window', 0.9, 0.9);
    scaleObject('window', 1.0, 1.0);

    makeLuaSprite('front', 'DiscordCity/discordCity-front', -1740, -776);
    setLuaSpriteScrollFactor('front', 0.9, 0.9);
    scaleObject('front', 1.0, 1.0);

    makeLuaSprite('road', 'DiscordCity/discordCity-road', -1761, 459);
    setLuaSpriteScrollFactor('road', 0.95, 0.95);
    scaleObject('road', 1.0, 1.0);

    makeLuaSprite('parking1', 'DiscordCity/discordCity-roadthingA', -1858, 820);
    setLuaSpriteScrollFactor('parking1', 1.05, 1.05);
    scaleObject('parking1', 1.0, 1.0);

    makeLuaSprite('parking2', 'DiscordCity/discordCity-roadthingB', -1881, 1099);
    setLuaSpriteScrollFactor('parking2', 1.15, 1.15);
    scaleObject('parking2', 1.0, 1.0);

    makeLuaSprite('car1', 'DiscordCity/discordCity-car', -2119, 943);
    setLuaSpriteScrollFactor('car1', 1.2, 1.2);
    scaleObject('car1', 1.0, 1.0);

    makeLuaSprite('car2', 'DiscordCity/discordCity-car', 995, 564);
    setLuaSpriteScrollFactor('car2', 0.9, 0.9);
    scaleObject('car2', 1.1, 1.1);

    makeLuaSprite('fence', 'DiscordCity/discordCity-fence', 611, 757);
    setLuaSpriteScrollFactor('fence', 1.2, 1.2);
    scaleObject('fence', 1.1, 1.1);

    addLuaSprite('sky', false);
    addLuaSprite('back', false);
    addLuaSprite('mid', false);
    addLuaSprite('window', false);
    addLuaSprite('front', false);
    addLuaSprite('road', false);
    addLuaSprite('parking1', false);
    addLuaSprite('parking2', false);
    addLuaSprite('car1', true);
    addLuaSprite('car2', true);
    addLuaSprite('fence', true);
end

function onStepHit()
    if songName == "Crash-Out" then
        if curStep == 776 then
            doTweenAlpha('tweenIN', 'car1', 0, 1, 'linear')
            doTweenAlpha('tweenIN1', 'car2', 0, 1, 'linear')
            doTweenAlpha('tweenIN2', 'fence', 0, 1, 'linear')
        end

        if curStep == 1000 then
            doTweenAlpha('tweenOUT', 'car1', 1, 1, 'linear')
            doTweenAlpha('tweenOUT1', 'car2', 1, 1, 'linear')
            doTweenAlpha('tweenOUT2', 'fence', 1, 1, 'linear')
        end
    end

    if songName == "Tweakin" then
        if curStep == 776 then
            doTweenAlpha('tweenIN', 'car1', 0, 1, 'linear')
            doTweenAlpha('tweenIN1', 'car2', 0, 1, 'linear')
            doTweenAlpha('tweenIN2', 'fence', 0, 1, 'linear')
        end

        if curStep == 1048 then
            doTweenAlpha('tweenOUT', 'car1', 1, 1, 'linear')
            doTweenAlpha('tweenOUT1', 'car2', 1, 1, 'linear')
            doTweenAlpha('tweenOUT2', 'fence', 1, 1, 'linear')
        end
    end
end
