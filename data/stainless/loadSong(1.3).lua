local Data = {
    SecretKey = "blocks",

    Song = "Minecraft",

    StepActivation = false,
    StepToActivate = 0,
    StepToDeactivate = 0,

    SoundToPlay = "intro-discord",
    SoundVolume = 1,
    Delay = 0.3
}

local KeyPressed = 1;
local MaxKeys = 0;

local GameOverKeyPressed = false;
local canType = true;

function executeSplit(string)
    local returnTable = {};
    for letter in string.gmatch(string, ".") do
        table.insert(returnTable, letter);
    end
    return returnTable;
end

function tablelength(T)
    local count = 0;
    for _ in pairs(T) do
        count = count + 1
    end
    return count;
end

local SecretKey = executeSplit(Data.SecretKey:upper());

MaxKeys = tablelength(SecretKey) + 1

function CheckKey()
    if KeyPressed == MaxKeys then
        canType = false;
        if Data.SoundToPlay ~= "" and Data.SoundToPlay ~= nil and Data.SoundToPlay ~= 'none' then
            playSound(Data.SoundToPlay, Data.SoundVolume);
        end
        runTimer('timer1', Data.Delay);
        KeyPressed = 1;
    end
end

function onCreate()
    if Data.StepActivation == true then
        canType = false;
    end
end

function onTimerCompleted(tag)
    if tag == 'timer1' then
        loadSong(Data.Song);
    end
end

function onStepHit()
    if Data.StepActivation == true and curStep == Data.StepToActivate then
        canType = true;
    end
    if Data.StepActivation == true and curStep == Data.StepToDeactivate then
        canType = false;
    end
end

function onUpdate()
    if keyboardJustPressed(SecretKey[1]) and canType then -- CREDITS TO CAPTAIN BALDI FOR MAKING A SIMPLE VERSION!!!!
        KeyPressed = KeyPressed + 1;
        table.remove(SecretKey, 1);
        CheckKey();
    end
end

function onGameOver()
    close()
end
