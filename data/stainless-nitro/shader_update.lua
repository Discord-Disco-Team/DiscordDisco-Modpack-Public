function onCreate()
    initLuaShader('HeatwaveShader');

    makeLuaSprite('caShader', '', 0, 0);
    setSpriteShader('caShader', 'HeatwaveShader');

    makeLuaSprite('heatwaveShader', '', 0, 0);
    setSpriteShader('heatwaveShader', 'HeatwaveShader');
    setShaderSampler2D('heatwaveShader', 'distortTexture', 'heatwave');
    runHaxeCode([[
        var filter:ShaderFilter = new ShaderFilter(game.getLuaObject('heatwaveShader').shader);

        game.camGame.filters = ([filter]);
    ]]);
end

local timeElapsed = 0
function onUpdate(elapsed)
    timeElapsed = timeElapsed + elapsed;
    setShaderFloat('heatwaveShader', 'iTime', timeElapsed * 0.8);
end
