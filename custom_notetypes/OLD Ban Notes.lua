function onCreate()
    -- Iterate over all notes
    for i = 0, getProperty('unspawnNotes.length') - 1 do
        -- Check if the note is a Fire Note
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'OLD Ban Note' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'NOTE_Ban_assets-OLD');
            setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true);
            if noGimmickMode == false then
                setPropertyFromGroup('unspawnNotes', i, 'multAlpha', 0.3);
            else
                setPropertyFromGroup('unspawnNotes', i, 'hitCausesMiss', true);
            end
        end
    end
end

function noteMiss(id, noteData, noteType, isSustainNote)
    if noteType == 'Ban Notes' and noGimmickMode == true then
        if steelSoulMode == true then
            setProperty('health', getProperty('health') - 1);
        else
            setProperty('health', getProperty('health') - 0.5);
        end
        characterPlayAnim('boyfriend', 'hurt', true);
        setProperty('boyfriend.specialAnim', true);
        ghostmisses = ghostmisses + 1;
    end
end
end
