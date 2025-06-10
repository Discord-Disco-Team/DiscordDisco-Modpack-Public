selectedChar = false;
curSelected = 1;

-- luaDebugMode = true;

--[[
    goes like:
    {
        {
            name = "Boyfriend (Old)",
            ids = {
                bf = "bf",
                gf = "gf",
                dad = "Luigifan"
            }
        }
    }
]]
characters = {};

function onCreate()
    -- ewwww its story mode
    if isStoryMode then
        close();
        return;
    end

    loadCharacters();
    setProperty('canPause', false);

    -- no characters, it seems.
    if characters == nil or #characters == 0 then
        close();
    end
end

function onUpdate(elapsed)
    if not selectedChar then
        if keyJustPressed('ui_left') then
            changeSelection(-1);
        end

        if keyJustPressed('ui_right') then
            changeSelection(1);
        end

        if keyJustPressed('accept') then
            doTweenAlpha('TWEAN', 'Selector', 0, 0.5, 'QuadInOut', 'linear')
            setProperty("charName.visible", false)
            selectedChar = true
            startCountdown();
            runTimer('niceTry', 0.1);
        end
    end
end

function onStartCountdown()
    if not isStoryMode and not selectedChar then
        return generateCharSelect();
    end
end

function onTimerCompleted(tag)
    if tag == 'niceTry' then
        setProperty('canPause', true);
    end
end

function onPause()
    if allowPause == false then
        return Function_Stop
    end
end

function generateCharSelect()
    makeLuaSprite('Selector', 'Selecty')
    setScrollFactor('Selector', 0, 0)
    setObjectCamera('Selector', 'hud')
    screenCenter('Selector')
    addLuaSprite('Selector')

    makeLuaText("charName", "", 1000, 0, 30)
    setTextSize("charName", 30)
    addLuaText("charName")

    changeSelection(nil);

    return Function_Stop;
end

function changeSelection(indexHop)
    if indexHop == nil then
        indexHop = 0;
    end

    curSelected = curSelected + indexHop;

    if curSelected <= 0 then
        curSelected = #characters;
    elseif curSelected > #characters then
        curSelected = 1;
    end

    if characters[curSelected].name ~= nil then
        setTextString("charName", characters[curSelected].name);
        screenCenter("charName", "x");
    end

    triggerEvent('Change Character', 'bf', characters[curSelected].ids.bf);
    triggerEvent('Change Character', 'gf', characters[curSelected].ids.gf);
    triggerEvent('Change Character', 'dad', characters[curSelected].ids.dad);

    cameraSetTarget('bf');
end

function loadCharacters()
    local songID = callMethodFromClass('backend.Paths', 'formatToSongPath', {songName});
    local charSelectJsonContent = getTextFromFile('data/' .. songID .. '/charSelect.json');
    if charSelectJsonContent == nil then
        characters = nil;
        return;
    end

    local charSelectJson = callMethodFromClass('tjson.TJSON', 'parse', {charSelectJsonContent});
    characters = charSelectJson.characters;

    for i, character in pairs(characters) do
        if character ~= nil and character.ids ~= nil then
            if character.ids.bf == nil then
                character.ids.bf = boyfriendName;
            end
            addCharacterToList(character.ids.bf, 'bf');

            if character.ids.gf == nil then
                character.ids.gf = gfName;
            end
            addCharacterToList(character.ids.gf, 'gf');

            if character.ids.dad == nil then
                character.ids.dad = dadName;
            end
            addCharacterToList(character.ids.dad, 'dad');
        else
            if character == nil then
                character = {
                    name = 'Null',
                    ids = {}
                };
            end

            character.ids = {
                bf = boyfriendName,
                gf = gfName,
                dad = dadName
            };
        end
    end
end
