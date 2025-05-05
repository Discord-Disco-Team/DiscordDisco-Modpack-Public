--[[
    CRT Shader by mr_chaoss
    - Scanline pulse on hits
    - RGB split

    Original Shader: https://www.shadertoy.com/view/sl3GDr
]]

local shaderName = "crt"

function onCreate()
    if shaders == false then
        close()
    end
    
    initLuaShader(shaderName)

    makeLuaSprite("vhsrgb")
    makeGraphic("vhsrgb", screenWidth, screenHeight)
    setSpriteShader("vhsrgb", shaderName)

    addHaxeLibrary("ShaderFilter", "openfl.filters")
    
    runHaxeCode([[
        var shader = game.getLuaObject("vhsrgb").shader;
        var filter = new ShaderFilter(shader);
        game.camHUD.setFilters([filter]);
        game.camGame.setFilters([filter]);
    ]])
    
    reloadShader()
end

function onUpdate(elapsed)
    local time = os.clock()
    setShaderFloat("vhsrgb", "iTime", time)

    if curStep == 1212 then
    reloadShader()
    end
end
