selectedChar = false;
curSelected = 1;
thingiePosition = {};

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
        playSound('ChooseYourDipshit', 0, 'ChooseYourDipshit', true)
        soundFadeIn('ChooseYourDipshit', 0.5, 0, 1)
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
            for i = 1, #characters do
                soundFadeOut('ChooseYourDipshit', 0.3, 0)
                doTweenAlpha('TWEAN' .. i, 'thingie' .. i, 0, (0.1 + (0.05 * i)), 'QuadInOut', 'linear')
                doTweenAlpha('TWEANAlpha', 'arrow', 0, 0.3, 'QuadInOut', 'linear')
                doTweenAlpha('TWEANBeta', 'enter', 0, 0.3, 'QuadInOut', 'linear')
                doTweenAlpha('TWEANCharlie', 'entertext', 0, 0.3, 'QuadInOut', 'linear')
                doTweenAlpha('TWEANDelta', 'overlay', 0, 0.3, 'QuadInOut', 'linear')
                doTweenAlpha('TWEANEpsilon', 'blacky', 0, 0.3, 'QuadInOut', 'linear')
                doTweenY('TWEANTop', 'top', -300, 0.3, 'ExpoIn')
                doTweenY('TWEANBottom', 'bottom', 300, 0.3, 'ExpoIn')
                setProperty("charName.visible", false)
                selectedChar = true
                doTweenAlpha('GUItweentest', 'camHUD', 1, 0.3, 'linear');
                startCountdown();
                runTimer('niceTry', 0.1);
                runTimer('removeALL', 0.6);
            end
        end

        for i = 1, #characters do
            local lerpVal = callMethodFromClass('Math', 'exp', {-elapsed * 9.6});
            setProperty('thingie' .. i .. '.x', lerp(thingiePosition[i], getProperty("thingie" .. i .. ".x"), lerpVal));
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
    elseif tag == 'removeALL' then
        removeLuaSprite('thingie')
        removeLuaSprite('arrow')
        removeLuaSprite('enter')
        removeLuaSprite('entertext')
        removeLuaSprite('top')
        removeLuaSprite('bottom')
        removeLuaSprite('overlay')
        removeLuaSprite('blacky')
    end
end

function generateCharSelect()

    setProperty('camHUD.alpha', 0);

    makeLuaSprite('overlay', '', -500, -500)
    makeGraphic('overlay', 2920, 2080, 'ef9aff')
    setObjectCamera('overlay', 'other')
    setScrollFactor('overlay', 0, 0)
    addLuaSprite('overlay')
    setProperty('overlay.alpha', 0.25)

    makeLuaSprite('blacky', '', -500, 560)
    makeGraphic('blacky', 2920, 80, '000000')
    setObjectCamera('blacky', 'other')
    setScrollFactor('blacky', 0, 0)
    addLuaSprite('blacky')
    setProperty('blacky.alpha', 0.65)

    makeLuaText("charName", "", 1000, 0, 665)
    setTextSize("charName", 30)
    setObjectCamera('charName', 'other')
    addLuaText("charName")

    makeLuaText("arrow", "↓", 1000, 0, 515)
    screenCenter("arrow", "X")
    setTextSize("arrow", 30)
    setObjectCamera('arrow', 'other')
    addLuaText("arrow")

    for i = 1, #characters do
        makeLuaSprite('thingie' .. i, "selector/" .. characters[i].ids.bf, 0, 530);
        setThingyPositions();
        setScrollFactor('thingie' .. i, 0, 0)
        setObjectCamera('thingie' .. i, 'other')
        setProperty('thingie' .. i .. '.x', thingiePosition[i]);
        setProperty('thingie' .. i .. '.antialiasing', false);
        setProperty('thingie' .. i .. '.alpha', 1 - (0.4 * math.abs(i - curSelected)) + 0.4);
        addLuaSprite('thingie' .. i);
    end

    makeLuaSprite('top', "TopSelect", 0, -300);
    setScrollFactor('top', 0, 0)
    setObjectCamera('top', 'other')
    setProperty('top'..'.antialiasing', false);
    scaleObject('top', 1.02, 1.02)
    addLuaSprite('top');

    makeLuaSprite('bottom', "BottomSelect", 0, 300);
    setScrollFactor('bottom', 0, 0)
    setObjectCamera('bottom', 'other')
    setProperty('bottom'..'.antialiasing', false);
    scaleObject('bottom', 1.02, 1.02)
    addLuaSprite('bottom');

    doTweenY('TWEANTop', 'top', 0, 1, 'ExpoOut')
    doTweenY('TWEANBottom', 'bottom', -7, 1, 'ExpoOut')

    makeLuaSprite('enter', "EnterKey", 1170, 565);
    setScrollFactor('enter', 0, 0)
    setObjectCamera('enter', 'other')
    scaleObject('enter', 0.7, 0.7)
    setProperty('enter'..'.antialiasing', false);
    addLuaSprite('enter');

    makeLuaText("entertext", "To Confirm Character", 1000, 650, 685)
    setTextSize("entertext", 20)
    setObjectCamera('entertext', 'other')
    addLuaText("entertext")

    changeSelection(nil);

    return Function_Stop;
end

function changeSelection(indexHop)
    if indexHop == nil then
        indexHop = 0;
    end

    playSound('scrollMenu', 0.3)

    curSelected = curSelected + indexHop;

    if curSelected <= 0 then
        curSelected = #characters;
    elseif curSelected > #characters then
        curSelected = 1;
    end

    setThingyPositions();
    for i = 1, #characters do
        setProperty('thingie' .. i .. '.alpha', 1 - (0.4 * math.abs(i - curSelected)) + 0.4);
    end

    if characters[curSelected].name ~= nil then
        setTextString("charName", "< "..characters[curSelected].name.." >");
        screenCenter("charName", "x");
    end

    triggerEvent('Change Character', 'bf', characters[curSelected].ids.bf);
    triggerEvent('Change Character', 'gf', characters[curSelected].ids.gf);
    triggerEvent('Change Character', 'dad', characters[curSelected].ids.dad);
    callOnLuas('addShaderToCharacters')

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
            callMethod('addCharacterToList', {character.ids.bf, 0});

            if character.ids.gf == nil then
                character.ids.gf = gfName;
            end
            callMethod('addCharacterToList', {character.ids.bf, 2});

            if character.ids.dad == nil then
                character.ids.dad = dadName;
            end
            callMethod('addCharacterToList', {character.ids.bf, 1});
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

function setThingyPositions()
    thingiePosition[curSelected] = (screenWidth - getProperty('thingie' .. curSelected .. '.width')) / 2;

    for i = 1, #characters do
        if i < curSelected then
            thingiePosition[i] = thingiePosition[curSelected] - (math.abs(i - curSelected) * 150);
        end

        if i > curSelected then
            thingiePosition[i] = thingiePosition[curSelected] + (math.abs(i - curSelected) * 150);
        end
    end
end

function onSongStart()
    stopSound('ChooseYourDipshit')
end

function lerp(a, b, t)
    return a * (1 - t) + b * t
end -- https://love2d.org/forums/viewtopic.php?t=83180
