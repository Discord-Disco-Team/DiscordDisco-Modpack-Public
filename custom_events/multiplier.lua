function onCreatePost()
    makeLuaSprite('temp');
    setSpriteShader('temp', 'multisplit')
    setShaderFloat('temp', 'multi', 1)
    runHaxeCode("camGame.filters = [new ShaderFilter(game.getLuaObject('temp').shader)];")
end

function onEvent(e, v1)
    if e == 'multiplier' then
        setShaderFloat('temp', 'multi', tonumber(v1))
    end
end
