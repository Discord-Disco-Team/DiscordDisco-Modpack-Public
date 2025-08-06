function onCreate()
    for i = 0, getProperty('unspawnNotes.length') - 1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'Bullet Note' then
            if noGimmickMode == true then
                setPropertyFromGroup('unspawnNotes', i, 'texture', 'NOTE_test_assets'); -- Change texture
                setPropertyFromGroup('unspawnNotes', i, 'missHealth', 1);
            else
                setPropertyFromGroup('unspawnNotes', i, 'missHealth', 0.0475); -- Change amount of health to take when you miss like a fucking moron
            end
            setPropertyFromGroup('unspawnNotes', i, 'hitCausesMiss', false);
            setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true);
            setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', false);
        end
    end
    -- debugPrint('Script started!')
end

-- Function called when you hit a note (after note hit calculations)
-- id: The note member id, you can get whatever variable you want from this note, example: "getPropertyFromGroup('notes', id, 'strumTime')"
-- noteData: 0 = Left, 1 = Down, 2 = Up, 3 = Right
-- noteType: The note type string/tag
-- isSustainNote: If it's a hold note, can be either true or false
function goodNoteHit(id, noteData, noteType, isSustainNote)
    if noteData == 0 and noteType == 'Bullet Note ' then
        characterPlayAnim('boyfriend', 'dodge', false);
        setProperty('boyfriend.specialAnim', false)
    elseif noteData == 1 and noteType == 'Bullet Note ' then
        characterPlayAnim('boyfriend', 'dodge', false);
        setProperty('boyfriend.specialAnim', false)
    elseif noteData == 2 and noteType == 'Bullet Note ' then
        characterPlayAnim('boyfriend', 'dodge', false);
        setProperty('boyfriend.specialAnim', false)
    elseif noteData == 3 and noteType == 'Bullet Note ' then
        characterPlayAnim('boyfriend', 'dodge', false);
        setProperty('boyfriend.specialAnim', false)
    end
    if noteType == 'Bullet Note' then
        cameraShake('game', '0.03', '0.05');
    end
end

function noteMiss(id, noteData, noteType, isSustainNote)
    if noteType == 'Bullet Note' then
        -- put something here if you want
    end
end
