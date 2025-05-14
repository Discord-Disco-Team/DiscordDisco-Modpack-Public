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

        addLuaSprite("sky", false)
        addLuaSprite("back", false)
        addLuaSprite("mid", false)
        addLuaSprite("stage", false)

end
