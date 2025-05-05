local shaderName = "uh"

function onCreate()
    if shadersEnabled == false then
        close()
    end

    initLuaShader(shaderName)
    
    makeLuaSprite("awesomeGlow")
    makeGraphic("awesomeGlow", screenWidth, screenHeight)
    setSpriteShader("awesomeGlow", shaderName)
    addHaxeLibrary("ShaderFilter", "openfl.filters")
end

function onUpdate(elapsed)
    if curStep == 1038 then
        
    runHaxeCode([[
        var shader = game.getLuaObject("awesomeGlow").shader;
        var filter = new ShaderFilter(shader);
        game.camGame.setFilters([filter]);
    ]]) 

    reloadShader()

    end
end
