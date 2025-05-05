function onUpdatePost(elapsed)
    setProperty("iconP1.x", 950, 50)    
    setProperty("iconP2.x", 175, 50)
end

function onCreate()
    makeAnimatedLuaSprite('Eye', 'Eye', 100, -200)
	addAnimationByPrefix('Eye', 'Eye', 'Eye', 8 , true)
	scaleObject("Eye", 1.8, 1.8)
	setScrollFactor("Eye", 0, 0)

    makeLuaSprite('Black')
    makeGraphic("Black", screenWidth * 5, screenHeight * 5, '000000')
    screenCenter('Black')
end

function onUpdate()

    if curStep == 776 then
        triggerEvent('Camera Follow Pos', '1000', '350')
        setProperty('boyfriend.alpha', 0)
		setProperty('dad.alpha', 0)
        addLuaSprite('Black')
	end

	if curStep == 908 then
		setProperty('boyfriend.alpha', 1)
	end

    if curStep == 986 then
        addLuaSprite('Eye', false)
        playAnim('Eye', 'Eye', true)
    end
    
    if curStep == 1048 then
        triggerEvent('Camera Follow Pos', '', '')
        setProperty('dad.alpha', 1)
        setProperty('health', 1)
        if getProperty("boyfriend.curCharacter") == 'luifann-player' then
        triggerEvent('Change Character', 'bf', 'ttfan')
        end
        removeLuaSprite('Black')
        removeLuaSprite('Eye')
    end
    
    if curStep > 1048 then
        for notesLength = 0,getProperty('notes.length') do
            if getPropertyFromGroup('notes',notesLength,'hitHealth') > 0 and getProperty('health') > 1 then
                setPropertyFromGroup('notes',notesLength,'hitHealth', 0)
            end
        end
    end
end

function opponentNoteHit()
    if curStep > 1304 then
    health = getProperty('health')
        if getProperty('health') > 0.1 then
            setProperty('health', health- 0.01);
        end
    end
end