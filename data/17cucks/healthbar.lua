function onUpdate(elapsed)
    setProperty('iconP1.flipX', 1)
    setProperty('iconP2.flipX', 1)
    setProperty('healthBar.flipX', 1)
end

function onUpdatePost()
    setProperty('iconP1.x', -800 + getProperty('healthBar.x') +
        (getProperty('healthBar.width') * (remapToRange(getProperty('healthBar.percent'), -1, -100, 100, 0) * 0.01)) -
        (150 * getProperty('iconP1.scale.x')) / 2 - 26 * 2)
    setProperty('iconP2.x', -800 + getProperty('healthBar.x') +
        (getProperty('healthBar.width') * (remapToRange(getProperty('healthBar.percent'), 0, -100, 100, 0) * 0.01)) +
        (150 * getProperty('iconP2.scale.x') - 150) / 2 - 26)
end

function remapToRange(value, start1, stop1, start2, stop2)
    return start2 + (value - start1) * ((stop2 - start2) / (stop1 - start1))
end
