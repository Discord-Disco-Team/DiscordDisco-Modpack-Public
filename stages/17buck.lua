function onCreate() 

	setPropertyFromClass('GameOverSubstate', 'characterName', 'bf_ourple')
	makeLuaSprite('backstage','cucky', -2050,-1080)
	scaleObject('backstage', 199, 199)
	updateHitbox('backstage')
	setProperty('backstage.antialiasing', false)
	addLuaSprite('backstage', false)

	makeAnimatedLuaSprite('Eye', 'Eye', 100, -200)
	addAnimationByPrefix('Eye', 'Eye', 'Eye', 8 , true)
	scaleObject("Eye", 1.8, 1.8)
	setScrollFactor("Eye", 0, 0)

end

function onUpdate()
	if songName == 'tweakin' then

		if curStep == 776 then
		removeLuaSprite('backstage', false)
		end

		if curStep == 986 then
		addLuaSprite('Eye', false)
		playAnim('Eye', 'Eye', true)
		end

		if curStep == 1048 then
		addLuaSprite('backstage', false)
		removeLuaSprite('Eye')
		end

	end
end
