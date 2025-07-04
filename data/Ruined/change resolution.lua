local lastWindowPositions = {
    x = 0,
    y = 0,
    width = 0,
    height = 0,
    fullscreen = false,
    maximized = false
}

function onCreatePost()
    setProperty('canPause', false);
    lastWindowPositions.x = getPropertyFromClass("openfl.Lib", "application.window.x");
    lastWindowPositions.y = getPropertyFromClass("openfl.Lib", "application.window.y");
    lastWindowPositions.width = getPropertyFromClass("openfl.Lib", "application.window.width");
    lastWindowPositions.height = getPropertyFromClass("openfl.Lib", "application.window.height");
    lastWindowPositions.fullscreen = getPropertyFromClass("openfl.Lib", "application.window.fullscreen");
    lastWindowPositions.maximized = getPropertyFromClass("openfl.Lib", "application.window.maximized");

    setPropertyFromClass("openfl.Lib", "application.window.fullscreen", false);
    setPropertyFromClass("openfl.Lib", "application.window.maximized", false);
    setPropertyFromClass("openfl.Lib", "application.window.resizable", false);

    callMethodFromClass('flixel.FlxG', 'resizeWindow', {1280 - (170 * 2), 720});
    setPropertyFromClass('lime.app.Application', 'current.window.x', (getPropertyFromClass('flixel.FlxG',
        'stage.window.display.bounds.width') - (1280 - (170 * 2))) / 2)
    setPropertyFromClass('lime.app.Application', 'current.window.y',
        (getPropertyFromClass('flixel.FlxG', 'stage.window.display.bounds.height') - 720) / 2)

    -- callMethodFromClass('flixel.FlxG', 'resizeGame', {1120, 720});
end

local doCameraStuffsQueue = 2;

function onUpdate()
    if doCameraStuffsQueue > 0 then
        callMethodFromClass('flixel.FlxG', 'scaleMode.scale.set', {1, 1});

        for i, value in pairs({'camGame', 'camHUD', 'camOther'}) do
            setProperty(value .. '.width', 1280 - (170 * 2));
            runHaxeCode([[
				game.]] .. value .. [[.onResize();
			]]);
        end

        setPropertyFromClass('flixel.FlxG', 'game.x', 0);
        setPropertyFromClass('flixel.FlxG', 'game.y', 0);

        setProperty('camGame.deadzone.x', (getProperty('camGame.width') - getProperty('camFollow.width')) / 2);
        setProperty('camGame.deadzone.y', (getProperty('camGame.height') - getProperty('camFollow.height')) / 2 -
            getProperty('camFollow.height') * 0.25);
        setProperty('camGame.deadzone.width', getProperty('camFollow.width'));
        setProperty('camGame.deadzone.height', getProperty('camFollow.height'));
        doCameraStuffsQueue = doCameraStuffsQueue - 1;

        if doCameraStuffsQueue < 1 then
            setProperty('canPause', true);
        end
    end
    if getPropertyFromClass("openfl.Lib", "application.window.fullscreen") then
        setPropertyFromClass("openfl.Lib", "application.window.fullscreen", false);
        setProperty('canPause', false);
        doCameraStuffsQueue = 2;
    end
end

function onDestroy()
    revertWindow()
end

function onGameOver()
    revertWindow()
    setProperty('camGame.deadzone.width', 0)
    setProperty('camGame.deadzone.height', 0)
    screenCenter('camGame')
    screenCenter('camHUD')
    screenCenter('camOther')
end

function onEndSong()
    revertWindow()
    screenCenter('camGame')
    screenCenter('camHUD')
    screenCenter('camOther')
end

function revertWindow()
    setPropertyFromClass("openfl.Lib", "application.window.x", lastWindowPositions.x);
    setPropertyFromClass("openfl.Lib", "application.window.y", lastWindowPositions.y);
    setPropertyFromClass("openfl.Lib", "application.window.width", lastWindowPositions.width);
    setPropertyFromClass("openfl.Lib", "application.window.height", lastWindowPositions.height);
    setPropertyFromClass("openfl.Lib", "application.window.fullscreen", lastWindowPositions.fullscreen);
    setPropertyFromClass("openfl.Lib", "application.window.maximized", lastWindowPositions.maximized);
end