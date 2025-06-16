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
        setProperty('canPause', true);
        close();
    else
        playMusic('ChooseYourDipshit', 0, true)
        soundFadeIn(_, 0.5, 0, 1)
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
            for i = 1,#characters do
            doTweenAlpha('TWEAN'..i, 'thingie'..i, 0, (0.1 + (0.1 * i)), 'QuadInOut', 'linear')
            setProperty("charName.visible", false)
            selectedChar = true
            doTweenAlpha('GUItweentest', 'camHUD', 1, 0.3, 'linear');
            startCountdown();
            soundFadeOut(_, 0.3, 0)
            runTimer('niceTry', 0.1);
            end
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

function generateCharSelect()

    setProperty('camHUD.alpha', 0);

    makeLuaText("charName", "", 1000, 0, 665)
    setTextSize("charName", 30)
    setObjectCamera('charName', 'other')
    addLuaText("charName")

    for i = 1,#characters do
    makeLuaSprite('thingie'..i, "selector/"..characters[i].ids.bf, 0, 530);
    setScrollFactor('thingie'..i, 0, 0)
    setObjectCamera('thingie'..i, 'other')
    screenCenter('thingie'..i, "X")
    setProperty('thingie'..i..'.x', getProperty("thingie"..i..".x") + (i*150) - 150);
    setVar('storagething'..i, getProperty("thingie"..i..".x"))
    setProperty('thingie'..i..'.antialiasing', false);
    --setProperty('thingie'..i..'.alpha', 1 - (0.3*i) + 0.3);
    addLuaSprite('thingie'..i);
    end

    changeSelection(nil);

    return Function_Stop;
end

function changeSelection(indexHop)
    if indexHop == nil then
        indexHop = 0;
    end

    playSound('scrollMenu', 0.3)

    curSelected = curSelected + indexHop;

    for i = 1,#characters do
        if curSelected > #characters then
        screenCenter('thingie'..i, "X")
        doTweenX("LMAOresturn"..i, 'thingie'..i, getProperty("thingie"..i..".x") + (i*150) - 150, 0.05);
        elseif curSelected <= 0 then
        doTweenX("LMAO"..i, 'thingie'..i, getProperty("thingie"..i..".x") + (#characters*-150) + 150, 0.05)
        else
        doTweenX("LMAO"..i, 'thingie'..i, getProperty("thingie"..i..".x") + (indexHop*-150), 0.05)
        end
    end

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

function onSongStart()
    stopSound(_)
end
