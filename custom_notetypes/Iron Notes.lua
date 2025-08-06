function onCreate()
    -- Iterate over all notes
    for i = 0, getProperty('unspawnNotes.length') - 1 do
        -- Check if the note is a Iron Notes
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Iron Notes' then
            if noGimmickMode == true then
                setPropertyFromGroup('unspawnNotes', i, 'texture', 'NOTE_Iron_assets'); -- Change texture
                setPropertyFromGroup('unspawnNotes', i, 'missHealth', 0.5);
            else
                setPropertyFromGroup('unspawnNotes', i, 'missHealth', 0.0475); -- Change amount of health to take when you miss like a fucking moron
            end
        end
    end
end
