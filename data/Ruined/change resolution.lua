luaDebugMode = true;

local lastWindowPositions = {
	x = 0;
	y = 0;
	width = 0;
	height = 0;
	fullscreen = false;
	maximized = false;
}

function onCreatePost()
	lastWindowPositions.x = getPropertyFromClass("openfl.Lib", "application.window.x");
	lastWindowPositions.y = getPropertyFromClass("openfl.Lib", "application.window.y");
	lastWindowPositions.width = getPropertyFromClass("openfl.Lib", "application.window.width");
	lastWindowPositions.height = getPropertyFromClass("openfl.Lib", "application.window.height");
	lastWindowPositions.fullscreen = getPropertyFromClass("openfl.Lib", "application.window.fullscreen");
	lastWindowPositions.maximized = getPropertyFromClass("openfl.Lib", "application.window.maximized");

	setPropertyFromClass("openfl.Lib", "application.window.fullscreen", false);
	setPropertyFromClass("openfl.Lib", "application.window.maximized", false);
	setPropertyFromClass("openfl.Lib", "application.window.resizable", false);

	setPropertyFromClass("openfl.Lib", "current.stage.stageWidth", 1280 - (170 * 2));
	callMethodFromClass('flixel.FlxG', 'resizeWindow', {1280 - (170 * 2), 720});
	setPropertyFromClass("openfl.Lib", "application.window.x", getPropertyFromClass("openfl.Lib", "application.window.x") + 170);
	--callMethodFromClass('flixel.FlxG', 'resizeGame', {1120, 720});

	setProperty('camGame.x', -170);
end

function onUpdate()
	if getPropertyFromClass("openfl.Lib", "application.window.fullscreen") then
		setPropertyFromClass("openfl.Lib", "application.window.fullscreen", false);
		setPropertyFromClass("openfl.Lib", "current.stage.stageWidth", 1280 - (170 * 2));
	end
end

function onDestroy()
	setPropertyFromClass("openfl.Lib", "current.stage.stageWidth", 1280);
	setPropertyFromClass("openfl.Lib", "application.window.x", lastWindowPositions.x);
	setPropertyFromClass("openfl.Lib", "application.window.y", lastWindowPositions.y);
	setPropertyFromClass("openfl.Lib", "application.window.width", lastWindowPositions.width);
	setPropertyFromClass("openfl.Lib", "application.window.height", lastWindowPositions.height);
	setPropertyFromClass("openfl.Lib", "application.window.fullscreen", lastWindowPositions.fullscreen);
	setPropertyFromClass("openfl.Lib", "application.window.maximized", lastWindowPositions.maximized);
end