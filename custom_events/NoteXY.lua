function onEvent(name)
    if name == 'NoteXY' then
        local keepScroll = false
        ---Note X
        local lx = getRandomInt(50, 688.75);
        local dx = lx + getRandomInt(100, 200);
        local ux = dx + getRandomInt(100, 200);
        local rx = ux + getRandomInt(100, 200);
        ---Note Y
        local ly = getRandomInt(150, 530);
        ---Note moving to X
        noteTweenX('NoteMove1', 4, lx, 0.0001, cubeInOut);
        noteTweenX('NoteMove2', 5, dx, 0.0001, cubeInOut);
        noteTweenX('NoteMove3', 6, ux, 0.0001, cubeInOut);
        noteTweenX('NoteMove4', 7, rx, 0.0001, cubeInOut);
        ---Note moving to Y
        noteTweenY('NoteMove5', 4, ly, 0.0001, cubeInOut);
        if ly == 315 then
            local dy = getRandomInt(0, 10);
            local uy = getRandomInt(0, 10);
            local ry = getRandomInt(0, 10);

            noteTweenY('NoteMove6', 5, (getProperty(defaultPlayerStrumY0) - dy), 0.0001, cubeInOut);
            noteTweenY('NoteMove7', 6, (getProperty(defaultPlayerStrumY1) + uy), 0.0001, cubeInOut);
            noteTweenY('NoteMove8', 7, (getProperty(defaultPlayerStrumY2) - ry), 0.0001, cubeInOut);
        elseif ly > 315 then
            local dyr = ly + getRandomInt(-50, 100);
            local uyr = ly + getRandomInt(-50, 100);
            local ryr = ly + getRandomInt(-50, 100);

            noteTweenY('NoteMove9', 5, dyr, 0.0001, cubeInOut);
            noteTweenY('NoteMove10', 6, uyr, 0.0001, cubeInOut);
            noteTweenY('NoteMove11', 7, ryr, 0.0001, cubeInOut);
            for i = 0, 7 do
                setPropertyFromGroup('playerStrums', i, 'downScroll', true);
            end

            for i = 0, getProperty('notes.length') - 1 do
                if getProperty('notes.members[' .. i .. '].isSustainNote') then
                    setProperty('notes.members[' .. i .. '].flipY', true);
                end
            end

            for i = 0, getProperty('unspawnNotes.length') - 1 do
                if getProperty('unspawnNotes[' .. i .. '].isSustainNote') then
                    setProperty('unspawnNotes[' .. i .. '].flipY', true);
                end
            end

        elseif ly < 315 then
            local dyl = ly + getRandomInt(-100, 50);
            local uyl = ly + getRandomInt(-100, 50);
            local ryl = ly + getRandomInt(-100, 50);

            noteTweenY('NoteMove12', 5, dyl, 0.0001, cubeInOut);
            noteTweenY('NoteMove13', 6, uyl, 0.0001, cubeInOut);
            noteTweenY('NoteMove14', 7, ryl, 0.0001, cubeInOut);
            for i = 0, 7 do
                setPropertyFromGroup('playerStrums', i, 'downScroll', false);
            end

            for i = 0, getProperty('notes.length') - 1 do
                if getProperty('notes.members[' .. i .. '].isSustainNote') then
                    setProperty('notes.members[' .. i .. '].flipY', false);
                end
            end

            for i = 0, getProperty('unspawnNotes.length') - 1 do
                if getProperty('unspawnNotes[' .. i .. '].isSustainNote') then
                    setProperty('unspawnNotes[' .. i .. '].flipY', false);
                end
            end
        end
    end
end
