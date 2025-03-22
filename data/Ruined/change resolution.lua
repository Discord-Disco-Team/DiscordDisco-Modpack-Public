luaDebugMode = true;

function onCreatePost()
	setPropertyFromClass("openfl.Lib", "current.stage.stageWidth", 1280 - (170 * 2));
	callMethodFromClass('flixel.FlxG', 'resizeWindow', {1280 - (170 * 2), 720});
	setPropertyFromClass("openfl.Lib", "application.window.x", getPropertyFromClass("openfl.Lib", "application.window.x") + 170);
	--callMethodFromClass('flixel.FlxG', 'resizeGame', {1120, 720});

	setProperty('camGame.x', -170);
end

function onDestroy()
	setPropertyFromClass("openfl.Lib", "current.stage.stageWidth", 1280);
	callMethodFromClass('flixel.FlxG', 'resizeWindow', {1280, 720});
	setPropertyFromClass("openfl.Lib", "application.window.x", getPropertyFromClass("openfl.Lib", "application.window.x") - 170);
end