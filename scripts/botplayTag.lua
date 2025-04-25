function onCreatePost()
	if not botPlay then
		close();
		return Function_Continue;
	end

	makeLuaSprite('discordAppTag', 'appTag', 0, 0);
	addToGroup('uiGroup', 'discordAppTag')
	setObjectCamera('discordAppTag', 'camHUD');
	addLuaSprite('discordAppTag', true);
	runHaxeCode([[
		game.luaArray.remove(parentLua);
		game.luaArray.push(parentLua);
	]]);
end

function onUpdatePost(elapsed)
	setProperty('discordAppTag.x', getProperty('iconP1.x') + 100);
	setProperty('discordAppTag.y', getProperty('iconP1.y'));
	setProperty('discordAppTag.scale.x', getProperty('iconP1.scale.x'));
	setProperty('discordAppTag.scale.y', getProperty('iconP1.scale.y'));
end