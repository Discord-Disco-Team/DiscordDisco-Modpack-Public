function onCreatePost()
    -- background shit

    makeAnimatedLuaSprite('CORE', 'DiscCore', -1100, -1500)
    addAnimationByPrefix('CORE', 'spin', 'Spin', 24, true)
    setScrollFactor('CORE', 0.1, 0.1);
    scaleObject('CORE', 8.5, 8.5);
    addLuaSprite('CORE', false);
    playAnim('CORE', 'spin')
    setProperty('CORE.alpha', 0)

    makeLuaSprite('floor', 'ShatteringFloor', -245, -1300);
    scaleObject('floor', 2, 2);

    setVanishOffset(245, -100)
    setPerspective('floor', 0.5)

    addLuaSprite('floor', false);
end

function onStepHit()
	if curStep == 512 then
	    for i = 1,200 do
	    randomSize = getRandomFloat(0.05, 0.2)
	    makeLuaSprite(i, 'Shatterstar', getRandomInt(-2500, 3850), getRandomInt(-1570, 2000))
	    setLuaSpriteScrollFactor(i, randomSize, randomSize);
	    scaleObject(i, randomSize, randomSize);
	    setProperty(i..".alpha", getRandomFloat(0.5, 1))
	    addLuaSprite(i, false);
		setObjectOrder(i, 0)
	    end
	end

	if curStep == 1528 then
	    doTweenAlpha('tweenCORE', 'CORE', 1, 0.55)
		setObjectOrder('CORE', 0)
	end

	if curStep == 1536 then
	    for i = 201,600 do
	    randomSize = getRandomFloat(0.05, 0.2)
	    makeLuaSprite(i, 'Shatterstar', getRandomInt(-2500, 3850), getRandomInt(-1570, 2000))
	    setLuaSpriteScrollFactor(i, randomSize, randomSize);
	    scaleObject(i, randomSize, randomSize);
	    setProperty(i..".alpha", getRandomFloat(0.5, 1))
	    addLuaSprite(i, false);
		setObjectOrder(i, 0)
	    end
		setObjectOrder('CORE', 0)
	end
end