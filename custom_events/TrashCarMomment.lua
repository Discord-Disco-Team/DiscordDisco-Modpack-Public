function onCreate()
	if songName == 'Pull Up' then
		CarX = -500
		CarY = 250
		CarFlingX = -800
		CarFlingY = -400
	else
		CarX = 500
		CarY = 450
		CarFlingX = -800
		CarFlingY = -400
	end

	makeLuaSprite('Carlol', 'TrashCar', CarX, CarY)
	addLuaSprite('Carlol', true)
	
	makeLuaText('Instructions', 'PRESS SPACE TO DODGE', 0, 450, 550)
	setTextSize('Instructions', 30);

	makeLuaSprite('whitebg', '', 0, 0)
	setScrollFactor('whitebg', 0, 0)
	makeGraphic('whitebg', 3840, 2160, 'ffffff')
	addLuaSprite('whitebg', false)
	setProperty('whitebg.alpha', 0)
	screenCenter('whitebg', 'xy')

	Zoom = getProperty('defaultCamZoom')
	PlayerX = getProperty("boyfriend.x") - 100
	PlayerY = getProperty("boyfriend.y") - 100
end

function onEvent(n, v1, v2)
	if n == 'TrashCarMomment' then
		if v1 == "open" then
			cookCheck = false; 
			window = true;
			Success = false;

			playSound('Honk', 1)
			addLuaText('Instructions')
			doTweenX('Car', 'Carlol', PlayerX, 1, 'QuadInOut', 2)

		elseif v1 == "close" then
			window = false;
			cookCheck = true; 
			removeLuaText('Instructions', false)
		end

		Check = v2
	end
end

function onUpdate()
    if window == true and keyJustPressed('Accept') then
		cancelTween('Car')
		doTweenX('CarZoom', 'Carlol', PlayerX, 0.1, 'QuadInOut')
		setProperty('boyfriend.color', FlxColor('BLACK'))
		setProperty('gf.color', FlxColor('BLACK'))
		setProperty('dad.color', FlxColor('BLACK'))
		setProperty('Carlol.color', FlxColor('RED'))
		setProperty('whitebg.alpha', 1)
		setProperty('defaultCamZoom', 1.5)
		triggerEvent('Camera Follow Pos', PlayerX + 50, PlayerY)
		runTimer('Parry', 0.5)
		removeLuaText('Instructions', false)
		window = false; 
		Success = true;
	end

	if cookCheck == true and Success == false then
		cancelTween('Car')

		if Check == nil or Check == '' then
			playSound('Boom', 0.6)		
		end

		doTweenAlpha('Car4', 'Carlol', 0, 1, 'QuadInOut')
		setProperty('health', getProperty('health') - 1);
		runTimer('Reset', 1.5)
		cookCheck = false
	end
end

function onTimerCompleted(tag)
	if tag == "Parry" then

		if Check == nil or Check == '' then
			playSound('Boom', 0.6)		
		end

		triggerEvent('Camera Follow Pos')
		setProperty('defaultCamZoom', Zoom)
		setProperty('whitebg.alpha', 0)
		doTweenColor('Lolsilly', 'boyfriend', 'FFFFFF', 0.5, 'QuadInOut', 2)
		doTweenColor('Lolsilly1', 'gf', 'FFFFFF', 0.5, 'QuadInOut', 2)
		doTweenColor('Lolsilly2', 'dad', 'FFFFFF', 0.5, 'QuadInOut', 2)
		doTweenColor('Lolsilly3', 'Carlol', 'FFFFFF', 0.5, 'QuadInOut', 2)
		doTweenAngle('Car1', 'Carlol', 360, 1, 'Linear')
		doTweenX('Car2', 'Carlol', CarFlingX, 1, 'Linear')
		doTweenY('Car3', 'Carlol', CarFlingY, 1, 'Linear')
		doTweenAlpha('Car4', 'Carlol', 0, 1, 'Linear')
		runTimer('Reset', 1.5)
	end

	if tag == "Reset" then
		setProperty('whitebg.alpha', 0)
		cancelTween('Car1')
		cancelTween('Car2')
		cancelTween('Car3')
		cancelTween('Car4')
		removeLuaSprite('Carlol', false)
		addLuaSprite('Carlol', true)
		doTweenAlpha('CarRrt', 'Carlol', 1, 0.5, 'Linear')
		setProperty("Carlol.x", CarX)
		setProperty("Carlol.y", CarY)
		setProperty("Carlol.angle", 0)
	end
end

--[[ function onCreate()
	makeLuaSprite('Carlol', 'TrashCar', 1200, 250)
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
		cancelTween('Car')
		doTweenX('CarZoom', 'Carlol', PlayerX, 0.1, 'QuadInOut')
		setProperty('boyfriend.color', 'white')
		runTimer('Parry', 0.5)
		removeLuaText('Instructions', false)
		window = false; 
		Success = true;
	end

	if cookCheck == true and Success == false then
		cancelTween('Car')
		playSound('Boom', 0.6)
		doTweenAlpha('Car4', 'Carlol', 0, 1, 'QuadInOut')
		setProperty('health', getProperty('health') - 0.5);
		runTimer('Reset', 1.5)
		cookCheck = false
	end
end

function onTimerCompleted(tag)
	if tag == "Parry" then
		playSound('Boom', 0.6)
		doTweenColor('Lolsilly', 'boyfriend', 'FFFFFF', 1, 'QuadInOut', 2)
		doTweenAngle('Car1', 'Carlol', 360, 1, 'Linear')
		doTweenX('Car2', 'Carlol', 1500, 1, 'Linear')
		doTweenY('Car3', 'Carlol', -400, 1, 'Linear')
		doTweenAlpha('Car4', 'Carlol', 0, 1, 'Linear')
		runTimer('Reset', 1.5)
	end

	if tag == "Reset" then
		cancelTween('Car1')
		cancelTween('Car2')
		cancelTween('Car3')
		cancelTween('Car4')
		removeLuaSprite('Carlol', false)
		addLuaSprite('Carlol', true)
		doTweenAlpha('CarRrt', 'Carlol', 1, 0.5, 'Linear')
		setProperty("Carlol.x", 1200)
		setProperty("Carlol.y", 250)
		setProperty("Carlol.angle", 0)
	end
end 
]]