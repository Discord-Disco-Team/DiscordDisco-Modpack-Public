runHaxeCode([[
	import flixel.FlxCamera;
	import flixel.FlxCameraFollowStyle;
	function updateDeadzone(i:Int):Void
	{
		var camera:FlxCamera = FlxG.cameras.list[i];
		switch (camera.style)
		{
			case FlxCameraFollowStyle.LOCKON:
				var w:Float = 0;
				var h:Float = 0;
				if (camera.target != null)
				{
					w = camera.target.width;
					h = camera.target.height;
				}

				camera.deadzone.set((camera.width - w) / 2, (camera.height - h) / 2 - h * 0.25, w, h);
		}
	}
]]);

function onCreate()
    changeGameResolution(1280 - (170 * 2), 720);
end

function onDestroy()
    changeGameResolution(1280, 720);
end

function onGameOver()
    changeGameResolution(1280, 720);
end

function onEndSong()
    changeGameResolution(1280, 720);
end

function changeGameResolution(width, height)
    setPropertyFromClass('flixel.FlxG', 'width', width);
    setPropertyFromClass('flixel.FlxG', 'height', height);

    setPropertyFromClass('flixel.FlxG', 'initialWidth', width);
    setPropertyFromClass('flixel.FlxG', 'initialHeight', height);

    local wasInFullscreen = getPropertyFromClass('flixel.FlxG', 'stage.window.fullscreen');
    local wasMaximized = getPropertyFromClass('flixel.FlxG', 'stage.window.maximized');

    setPropertyFromClass('flixel.FlxG', 'stage.window.fullscreen', false);
    setPropertyFromClass('flixel.FlxG', 'stage.window.maximized', false);

    setPropertyFromClass('flixel.FlxG', 'stage.window.x',
        (getPropertyFromClass('flixel.FlxG', 'stage.window.display.bounds.width') - width) / 2);
    setPropertyFromClass('flixel.FlxG', 'stage.window.y',
        (getPropertyFromClass('flixel.FlxG', 'stage.window.display.bounds.height') - height) / 2);

    for i = 0, getPropertyFromClass('flixel.FlxG', 'cameras.list.length') - 1 do
        setPropertyFromClass('flixel.FlxG', 'cameras.list[' .. i .. '].width', width);
        setPropertyFromClass('flixel.FlxG', 'cameras.list[' .. i .. '].height', height);
        runHaxeFunction('updateDeadzone', {i});
    end

    callMethodFromClass('flixel.FlxG', 'resizeWindow', {width, height});
    callMethodFromClass('flixel.FlxG', 'resizeGame', {width, height});

    -- setPropertyFromClass('flixel.FlxG', 'stage.window.fullscreen', wasInFullscreen);
    -- setPropertyFromClass('flixel.FlxG', 'stage.window.maximized', wasMaximized);
end
