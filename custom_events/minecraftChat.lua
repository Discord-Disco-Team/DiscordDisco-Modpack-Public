-- Event By Cappes--
-- https://gamebanana.com/members/2943717--
-- https://www.youtube.com/channel/UCw3_9Y6Yc-K4lhlARuqe5kQ-- --its inactive lol--
local defaultCharacter = 'YourDefaultCharacter'
local defaultText = 'YourDefaultText'

local ID = 0
local textToWrite = 'hello world!'
local textCoordX = 0
local textCoordY = 600
local newY = 1

luaDebugMode = true;

function estimateTextWidth(text, averageLetterWidth)
    local width = string.len(text) * averageLetterWidth
    return width
end

function onEvent(name, value1, value2)
    if name == 'minecraftChat' then
        -- do the text formatting
        if value1 == '' then
            value1 = defaultCharacter
        end
        if value2 == '' then
            value2 = defaultText
        end
        textToWrite = tostring('<' .. value1 .. '> ' .. value2)
        ID = ID + 1

        local boxWidth = estimateTextWidth(textToWrite, 17)

        -- black box
        makeLuaSprite('chatBox' .. ID, nil, textCoordX, textCoordY + 3)
        makeGraphic('chatBox' .. ID, boxWidth, 36, '000000')
        setObjectCamera('chatBox' .. ID, 'hud')
        setProperty('chatBox' .. ID .. '.alpha', 0.4) -- Fix the quotes here
        addLuaSprite('chatBox' .. ID, true)

        -- Text Shadow
        makeLuaText('mcTextS' .. ID, '', boxWidth, textCoordX + 3, textCoordY + 3)
        setObjectCamera('mcTextS' .. ID, 'hud')
        setTextFont('mcTextS' .. ID, 'Minecraftia.otf')
        setTextAlignment('mcTextS' .. ID, 'Left')
        addLuaText('mcTextS' .. ID)
        setTextColor('mcTextS' .. ID, '3C3D38')
        setTextBorder('mcTextS' .. ID, 0)
        setTextSize('mcTextS' .. ID, 28)

        -- Text (Normal)
        makeLuaText('mcText' .. ID, '', boxWidth, textCoordX, textCoordY)
        setObjectCamera('mcText' .. ID, 'hud')
        setTextFont('mcText' .. ID, 'Minecraftia.otf')
        setTextAlignment('mcText' .. ID, 'Left')
        addLuaText('mcText' .. ID)
        setTextSize('mcText' .. ID, 28)
        setTextBorder('mcText' .. ID, 0)

        -- set all the shit
        setTextString('mcText' .. ID, textToWrite)
        setTextString('mcTextS' .. ID, textToWrite)
        runTimer('mcTextTimer' .. ID, 1.5) -- Fix the timer argument

        debugPrint(ID);

        for i = 1, tonumber(ID - 1) do
            -- Calculate the new Y position based on the iteration
            newY = textCoordY - ((36 * (ID - i)) - 3)
            -- Use doTweenY to animate the Y position
            if luaTextExists('mcTextS' .. i) then
                setProperty('mcTextS' .. i .. '.y', newY);
            end
            if luaTextExists('mcText' .. i) then
                setProperty('mcText' .. i .. '.y', newY);
            end
            if luaSpriteExists('chatBox' .. i) then
                setProperty('chatBox' .. i .. '.y', newY);
            end
        end

    elseif name == 'clearChat' then
        for i = 0, ID do -- Fix the loop range
            cancelTimer('mcTextTimer' .. i)
            runTimer('mcDeleteTimer' .. i, 0.0001)
        end
    end
end

function onTimerCompleted(tag)
    if stringStartsWith(tag, 'mcTextTimer') then
        local i = tonumber(string.sub(tag, string.len('mcTextTimer') + 1));
        doTweenAlpha('mcText' .. i, 'mcText' .. i, 0, 1.5, 'sineIn')
        doTweenAlpha('mcTextS' .. i, 'mcTextS' .. i, 0, 1.5, 'sineIn')
        doTweenAlpha('chatBox' .. i, 'chatBox' .. i, 0, 1.5, 'sineIn')
        runTimer('mcDeleteTimer' .. i, 1.5)
    elseif stringStartsWith(tag, 'mcDeleteTimer') then
        local i = tonumber(string.sub(tag, string.len('mcDeleteTimer') + 1));
        removeLuaSprite('mcText' .. i, true)
        removeLuaSprite('mcTextS' .. i, true)
        removeLuaSprite('chatBox' .. i, true)
        -- for optimization purposes
    end
end
