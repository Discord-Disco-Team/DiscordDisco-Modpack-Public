--oddly made by laztrix--
--note in camGame writed by BombasticTom--



-- [[ Offset ]]--
local noteOffsetBf = {0, 200}
local noteOffsetDad = {0, 0}


-- [[ mmmmmmmmmm idk ]]--
function onCreatePost()

    visibleHUDstuff(true)-- set to true if you want to keep the hud stuff

    -- [[ Hi BombasticTom ]] --
    runHaxeCode([[
        for (no in game.unspawnNotes)
        {
            no.cameras = [game.camGame];
            no.scrollFactor.set(1, 1);
        }

        // opponent and player strums
        for (n in game.opponentStrums)
        {
            n.cameras = [game.camGame];
            n.scrollFactor.set(1, 1);
        }
        for (n in game.playerStrums)
        {
            n.cameras = [game.camGame];
            n.scrollFactor.set(1, 1);
        }
    ]])
end
function onUpdatePost() -- uh just incase if the character is flying/moving
    for i = 0,3 do
		setPropertyFromGroup('strumLineNotes',i,'x',getProperty('dad.x') + noteOffsetDad[1] + (112 * (i % 4)))
		setPropertyFromGroup('strumLineNotes',i,'y',getProperty('dad.y') + noteOffsetDad[2])
	end
    for i = 4,7 do
        setPropertyFromGroup('strumLineNotes',i,'x',getProperty('boyfriend.x') + noteOffsetBf[1]  + (112 * (i % 4)))
		setPropertyFromGroup('strumLineNotes',i,'y',getProperty('boyfriend.y') + noteOffsetBf[2])
    end

--cus mf wont run perfectly
    runHaxeCode([[
        for (sp in game.grpNoteSplashes)
        {
            sp.cameras = [game.camGame];
            sp.scrollFactor.set(1, 1);
        }
    ]])
end
-- why did i make this dumb function??
function visibleHUDstuff(eheh)
    setProperty('scoreTxt.visible',eheh)
    setProperty('timeBar.visible',eheh)
    setProperty('timeBarBG.visible',eheh)
    setProperty('healthBarBG.visible',eheh)
    setProperty('timeTxt.visible',eheh)
    setProperty('healthBar.visible',eheh)
end

