--Made By thesilliestgeese, credit me if used in a mod!
selectedChar = false
charNum = 1

function onSongStart()
    debugPrint(getProperty("boyfriend.curCharacter"))
end

--local luaDebugMode = true
if not isStoryMode then
    function onCreatePost()
        makeLuaSprite('Selector', 'Selecty')
        setScrollFactor('Selector', 0, 0)
        setObjectCamera('Selector', 'hud')
        screenCenter('Selector')
        addLuaSprite('Selector')
        
        triggerEvent("Camera Follow Pos", "700", "500")
        characters = { 
            getProperty("boyfriend.curCharacter"),
            "bf-discord",
            "gf-discord",
            "bf",
            "Nitro bf",
            "yipbf" 
            }
        characterNames = {
            "Default",
            "Boyfriend",
            "Girlfriend",
            "Boyfriend (Classic)",
            "Boyfriend (Old)",
            "Boyfriend (TBH)"
            }
        for i = 1, #characters do
            debugPrint(i)
            addCharacterToList(characters[i], 'bf')
        end
        makeLuaText("charName", "", 1000, 0, 30)
        setTextSize("charName", 30)
        addLuaText("charName")
        -- dont edit from here on
        debugPrint(#characters)
        triggerEvent("Change Character", "0", characters[charNum])
    end
end

if not isStoryMode then
    function onUpdatePost(elapsed)
        if not selectedChar then
            if keyJustPressed("right") then
                    if charNum + 1 >= #characters + 1 then
                        charNum = 1
                    else
                        charNum = charNum + 1
                    end
                    triggerEvent("Change Character", "0", characters[charNum])
                    if charNum == 3 then
                        triggerEvent("Change Character", "2", "no-gf")
                        triggerEvent("Change Character", "1", "Scrimblo")
                    elseif charNum == 4 then
                        triggerEvent("Change Character", "2", "gf")
                        triggerEvent("Change Character", "1", "Scrimblo")
                    elseif charNum == 5 then
                        triggerEvent("Change Character", "2", "Nitro gf")
                        triggerEvent("Change Character", "1", "Scrimblo")
                    elseif charNum == 6 then
                        triggerEvent("Change Character", "2", "no-gf")
                        triggerEvent("Change Character", "1", "yippexe-hat")
                    else
                        triggerEvent("Change Character", "2", "Kittygf")
                        triggerEvent("Change Character", "1", "Scrimblo")
                    end
                end

                if keyJustPressed("left") then
                    if charNum == 1 then
                        charNum = #characters
                    else
                        charNum = charNum - 1
                    end
                    triggerEvent("Change Character", "0", characters[charNum])
                    if charNum == 3 then
                        triggerEvent("Change Character", "2", "no-gf")
                        triggerEvent("Change Character", "1", "Scrimblo")
                    elseif charNum == 4 then
                        triggerEvent("Change Character", "2", "gf")
                        triggerEvent("Change Character", "1", "Scrimblo")
                    elseif charNum == 5 then
                        triggerEvent("Change Character", "2", "Nitro gf")
                        triggerEvent("Change Character", "1", "Scrimblo")
                    elseif charNum == 6 then
                        triggerEvent("Change Character", "2", "no-gf")
                        triggerEvent("Change Character", "1", "yippexe-hat")
                    else
                        triggerEvent("Change Character", "2", "Kittygf")
                        triggerEvent("Change Character", "1", "Scrimblo")
                    end
                end
                screenCenter("charName", "x")
                if keyJustPressed("back") then
                    selectedChar = true
                    startCountdown()
                    restartSong()
                end
                if keyJustPressed("accept") then
                    triggerEvent("Camera Follow Pos", "", "")
                    doTweenAlpha('TWEAN', 'Selector', 0, 0.5, 'QuadInOut', 'linear')
                    setProperty("charName.visible", false)
                    selectedChar = true
                    startCountdown()
                end
                setTextString("charName", characterNames[charNum])
            end
        end
    end

if not isStoryMode then
    function onStartCountdown()
        if not selectedChar then
            return Function_Stop
        end
    end
end