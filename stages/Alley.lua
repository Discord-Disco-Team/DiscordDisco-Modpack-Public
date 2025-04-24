function onCreate()
	-- background shit
	
	makeLuaSprite('alley', 'alley', -700, -650);
	setLuaSpriteScrollFactor('alley', 1.0, 1.0);
	scaleObject('alley', 2.5, 2.5);

	addLuaSprite('alley', false);
	close(true);
end