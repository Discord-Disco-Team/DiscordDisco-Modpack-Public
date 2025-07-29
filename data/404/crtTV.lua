--[[
    CRT Shader by mr_chaoss
    - Scanline pulse on hits
    - RGB split

    Original Shader: https://www.shadertoy.com/view/sl3GDr
]] local shaderName = "crt"

function onCreate()
    if shadersEnabled == true then

        initLuaShader(shaderName)

        makeLuaSprite("vhsrgb")
        makeGraphic("vhsrgb", screenWidth, screenHeight)
        setSpriteShader("vhsrgb", shaderName)

        addHaxeLibrary("ShaderFilter", "openfl.filters")

        runHaxeCode([[
            var shader = game.getLuaObject("vhsrgb").shader;
            var filter = new ShaderFilter(shader);
            game.camHUD.filters = ([filter]);
            game.camGame.filters = ([filter]);
        ]])

        reloadShader()

    elseif shadersEnabled == false then
        close();
    end
end

function onUpdate(elapsed)
    if shadersEnabled == true then
        local time = os.clock()
        setShaderFloat("vhsrgb", "iTime", time)
    end
end

function onStepHit()
    if curStep == 1184 then
        runHaxeCode([[
            game.camHUD.filters = null;
            game.camGame.filters = null;
        ]])
    end

    if curStep == 1211 then
        setSpriteShader("vhsrgb", shaderName)
        runHaxeCode([[
            var shader = game.getLuaObject("vhsrgb").shader;
            var filter = new ShaderFilter(shader);
            game.camHUD.filters = ([filter]);
            game.camGame.filters = ([filter]);
        ]])
    end
end
