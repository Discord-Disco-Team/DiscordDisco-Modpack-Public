function onCreate()
    for i = 0, getProperty('unspawnNotes.length') - 1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'OLD Ban Notes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'NOTE_Ban_assets-OLD');
            if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
                setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true);
            else
                setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', true);
            end
            setPropertyFromGroup('unspawnNotes', i, 'hitCausesMiss', true);
            setPropertyFromGroup('unspawnNotes', i, 'rgbShader.enabled', false);
        end
    end
end

function noteMiss(id, noteData, noteType, isSustainNote)
    if noteType == 'OLD Ban Notes' then
        if curHealthStyle ~= 'energy' then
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
