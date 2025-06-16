function onCreatePost()
    setProperty('allowDebugKeys', false);
end

luaDebugMode = true

function onUpdate()
    if not isStoryMode then
        if keyJustPressed('debug_1') and keyPressed('up') or keyJustPressed('debug_2') and keyPressed('up') then
            setProperty('allowDebugKeys', true)
        elseif keyJustPressed('debug_1') and not keyPressed('up') or keyJustPressed('debug_2') and not keyPressed('up') then
            -- actual torture
            loadSong('Ruined', 0)
            setPropertyFromClass('states.PlayState', 'chartingMode', false)
            setPropertyFromClass('states.PlayState', 'isStoryMode', false)
            setPropertyFromClass('states.PlayState', 'campaignScore', 0)
            setPropertyFromClass('states.PlayState', 'campaignMisses', 0)
            setPropertyFromClass('states.PlayState', 'campaignAccuracy', {})
            callMethodFromClass('states.PlayState', 'resetCampaignRatings', {})
            setPropertyFromClass('states.PlayState', 'deathCounter', 0)
            setPropertyFromClass('states.PlayState', 'seenCutscene', false)
            setPropertyFromClass('states.PlayState', 'storyWeek',
                callMethodFromClass('backend.WeekData', 'weeksList.indexOf', {'weekDDXfreeRu'}))
        end
    end
end
