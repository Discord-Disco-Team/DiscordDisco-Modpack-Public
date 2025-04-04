function onEvent(n, v1, v2)
	if n == 'Trashy' then
		makeLuaSprite('Carlol', 'TrashCar', 0, 0)
		addLuaSprite('Carlol')

		setProperty('boyfriend.color', 'FFFFFF')
		doTweenColor('badapplexd', 'boyfriend', '000000', v2, 'linear')
	end
end
