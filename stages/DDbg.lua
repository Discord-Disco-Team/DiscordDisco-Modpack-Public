function onCreatePost()

        makeLuaSprite("sky", "GenericStage/sky", -2370, -1620)
		scaleObject("sky", 3.2, 3.2)
		setScrollFactor("sky", 0, 0)

        makeLuaSprite("stars", "GenericStage/stars", -1280, -520)
		scaleObject("stars", 2, 2)
		setScrollFactor("stars", 0.2, 0.2)

        makeLuaSprite("stage", "GenericStage/stage", -780, -520)
		scaleObject("stage", 2.6, 2.6)
		setScrollFactor("stage", 1, 1)

		makeLuaText('fix-lore', 'this is peak btw', 0, 550, 600);
		setTextSize('fix-lore', 50);
		setObjectCamera('fix-lore', 'camGame');
		setScrollFactor("fix-lore", 1, 1)
		addLuaSprite('fix-lore');
        
        makeAnimatedLuaSprite('back', 'GenericStage/back', -740, -460)
		addAnimationByPrefix('back', 'back', 'back', 24 , false)
		scaleObject("back", 2.5, 2.5)
		setScrollFactor("back", 1, 1)

        makeAnimatedLuaSprite('front', 'GenericStage/front', -740, -490)
		addAnimationByPrefix('front', 'idle', 'front', 24 , false)
		scaleObject("front", 2.5, 2.5)
		setScrollFactor("front", 1, 1)

		makeLuaSprite("meter", "GOONMETER", -960, -560)
		scaleObject("meter", 2.5, 2.6)
		setScrollFactor("meter", 0, 0)
		setProperty("meter.alpha", 0)

		addLuaSprite("meter", true)
        addLuaSprite("sky", false)
        addLuaSprite("stars", false)
        addLuaSprite("back", false)
        addLuaSprite("stage", false)
        addLuaSprite("front", true)
end

function onUpdate()
	if songName == "Bonetastic" then
		if curStep == 1 then
		removeLuaSprite("front", false)
		doTweenAlpha("exit", "meter", 1, 3, "expoOut")
		end

		if curStep == 124 then
		setProperty("meter.alpha", 0)
		addLuaSprite("front", true)
		end
	end
end

function onBeatHit()
	playAnim('back', 'back', false)
	playAnim('front', 'idle', false)
end
