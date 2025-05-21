function onCreate()

    setPropertyFromClass('GameOverSubstate', 'characterName', 'bf_ourple')
    makeLuaSprite('backstage', 'cucky', -2050, -1080)
    scaleObject('backstage', 199, 199)
    updateHitbox('backstage')
    setProperty('backstage.antialiasing', false)
    addLuaSprite('backstage', false)
end
