function onUpdatePost(elapsed)
    setProperty("iconP1.x", 950, 50)    
    setProperty("iconP2.x", 175, 50)
end

function onUpdate()
    for notesLength = 0, getProperty('notes.length') do
        if getPropertyFromGroup('notes',notesLength,'hitHealth') > 0 and getProperty('health') > 1 then
            setPropertyFromGroup('notes',notesLength,'hitHealth', 0)
        end
     end
end

function opponentNoteHit()
    health = getProperty('health')
        if getProperty('health') > 0.1 then
            setProperty('health', health - 0.01);
        end
end