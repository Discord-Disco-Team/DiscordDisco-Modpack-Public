function onCreate()
	-- background shit
	
	makeLuaSprite('Scimblstage', 'Scimblstage', -500, -1250);
	setLuaSpriteScrollFactor('Scimblstage', 1.0, 1.0);
	scaleObject('Scimblstage', 5, 5);

	makeLuaSprite('feddyland', 'feddyland', -900, -575);
	setLuaSpriteScrollFactor('feddyland', 1.0, 1.0);
	scaleObject('feddyland', 3, 3);

	addLuaSprite('Scimblstage', false);
end

function onStepHit()
	if curStep == 1300 then
		removeLuaSprite('Scimblstage', false);
		addLuaSprite('feddyland', false);
	end
end