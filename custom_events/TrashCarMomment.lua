function onCreate()
	makeLuaSprite('Carlol', 'TrashCar', -500, 250)
	addLuaSprite('Carlol', true)
	
	makeLuaText('Instructions', 'PRESS SPACE TO DODGE', 0, 450, 550)
	setTextSize('Instructions', 30);

	PlayerX = getProperty("boyfriend.x")
end

function onEvent(n, v1, v2)
	if n == 'TrashCarMomment' then
		if v1 == "open" then
			cookCheck = false; 
			window = true;
			Success = false;

			playSound('Honk', 1)
			removeLuaSprite('Carlol', false)
			addLuaSprite('Carlol', true)
			setProperty("Carlol.alpha", 1)
			setProperty("Carlol.x", -500)
			addLuaText('Instructions')
			doTweenX('Car', 'Carlol', PlayerX, v2, 'QuadInOut', 2)

		elseif v1 == "close" then
			window = false;
			cookCheck = true; 
			removeLuaText('Instructions', false)
		end
	end
end

function onUpdate()
    if window == true and keyJustPressed('Accept') then
		playSound('Boom', 0.6)
		setProperty('boyfriend.color', 'white')
		doTweenColor('Lolsilly', 'boyfriend', 'FFFFFF', 1, 'QuadInOut', 2)
		cancelTween('Carlol')
		doTweenAlpha('Car', 'Carlol', 0, 1, 'QuadInOut', 2)
		removeLuaText('Instructions', false)
		window = false; 
		Success = true;
	end

	if cookCheck == true and Success == false then
		playSound('Boom', 0.6)
		cancelTween('Carlol')
		doTweenAlpha('Car', 'Carlol', 0, 1, 'QuadInOut', 2)
		setProperty('health', getProperty('health') - 0.5);
	end
end