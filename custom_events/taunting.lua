function onSongStart()
    tntr = getProperty("boyfriend.curCharacter")
end

function onEvent(n, v1, v2)
    if n == 'taunting' then
        if v1 == "open" then
            window = true;
        elseif v1 == "close" then
            window = false;
        end

        if v2 == "boyfriend" then
            charTaunt = "bf-null";
        elseif v2 == "girlfriend" then
            charTaunt = "gf";
        elseif v2 == "player" then
            if tntr == "bf-tutorial" or tntr == "yipbf" then
                charTaunt = "bf-null";
            elseif tntr == "bf-discord" then
                charTaunt = "bf";
            elseif tntr == "Nitro bf" or tntr == "bf" then
                charTaunt = "bf-ngf";
            elseif tntr == "gf-discord" then
                charTaunt = "gf";
            end
        end
    end
end

function onUpdate()
    if window == true and keyJustPressed('taunt') then
        if charTaunt == "bf-null" then
            setProperty('health', 2);
        elseif charTaunt == "bf" then
            setProperty('health', 2);
            triggerEvent("Play Animation", "hey", "BF")
        elseif charTaunt == "bf-ngf" then
            setProperty('health', 2);
            triggerEvent("Play Animation", "hey", "BF")
        elseif charTaunt == "gf" then
            noteTweenAngle('A', 4, 360, 0.25, quintOut);
            noteTweenAngle('B', 5, 360, 0.25, quintOut);
            noteTweenAngle('C', 6, 360, 0.25, quintOut);
            noteTweenAngle('D', 7, 360, 0.25, quintOut);
        end
        playSound("Ey", 1)
    end
end
