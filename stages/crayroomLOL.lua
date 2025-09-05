runHaxeCode([[
    function jackieHitboxOverlap()
    {
        var jackieHitbox = game.getLuaObject('jackieHitbox');
        return FlxG.mouse.overlaps(jackieHitbox, game.camGame);
    }
]])

function onCreate()
    -- background shit

    makeLuaSprite('room', 'crayroom', -600, -400);
    scaleObject('room', 1.7, 1.7);
    addLuaSprite('room', false);

    makeLuaSprite('crayytable', 'craytable', -600, -400);
    scaleObject('crayytable', 1.7, 1.7);
    addLuaSprite('crayytable', true);

    if shadersEnabled == true then
        setProperty('crayytable.color', getColorFromHex("444444"))
        setProperty('room.color', getColorFromHex("444444"))
    end

    makeLuaSprite('jackieHitbox', nil, -600 + 231 * 1.7, -400 + 369 * 1.7);
    makeGraphic('jackieHitbox', 81 * 1.7, 91 * 1.7, '000000');
end

function onSongStart()
    removeLuaSprite('crayytable', false);
    addLuaSprite('crayytable', true);

    setPropertyFromClass('flixel.FlxG', 'mouse.visible', true);
end

function onDestroy()
    setPropertyFromClass('flixel.FlxG', 'mouse.visible', false);
end

function onUpdatePost(elapsed)
    if mouseClicked() and runHaxeFunction('jackieHitboxOverlap', {}) and startedCountdown and not getProperty('inCutscene') then
        -- as per lazis request (please dont kill me)

        setProperty('canPause', false);
        setProperty('paused', true);
        callMethodFromClass('flixel.FlxG', 'sound.music.pause', {});
        callMethod('vocals.pause', {});
        callMethod('opponentVocals.pause', {});
        startVideo('airy', false, true, false, true);
        runHaxeCode([[
            game.videoCutscene.finishCallback = function() {
                game.canPause = true;
                game.paused = false;
                game.inCutscene = false;
                game.resyncVocals();
            };
        ]]);
    end
end
