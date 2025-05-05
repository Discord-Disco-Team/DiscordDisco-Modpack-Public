local shaderName = "uh"

function onCreate()
    if shaders == false then
        close()
    end

    makeAnimatedLuaSprite('Eye', 'Eye', 100, -200)
	addAnimationByPrefix('Eye', 'Eye', 'Eye', 8 , true)
	scaleObject("Eye", 1.8, 1.8)
	setScrollFactor("Eye", 0, 0)

    initLuaShader(shaderName)
    
    makeLuaSprite("awesomeGlow")
    makeGraphic("awesomeGlow", screenWidth, screenHeight)
    setSpriteShader("awesomeGlow", shaderName)
    addHaxeLibrary("ShaderFilter", "openfl.filters")

    makeLuaSprite('Black')
    makeGraphic("Black", screenWidth * 5, screenHeight * 5, '000000')
    screenCenter('Black')
end

function onUpdate(elapsed)

    if curStep == 776 then
    addLuaSprite('Black')
    end
    
    if curStep == 986 then
    addLuaSprite('Eye', false)
    playAnim('Eye', 'Eye', true)
    end

    if curStep == 1038 then
        
    runHaxeCode([[
        var shader = game.getLuaObject("awesomeGlow").shader;
        var filter = new ShaderFilter(shader);
        game.camGame.setFilters([filter]);
    ]]) 

    reloadShader()

    end
    
    if curStep == 1048 then
    removeLuaSprite('Black')
    removeLuaSprite('Eye')
    end

    if curStep == 1050 then
    close();
    end
end
