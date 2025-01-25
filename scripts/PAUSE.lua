local pauseMusic = 'breakfast'
local txtFont = 'windows.ttf'
local songEnd = 90
local splashText = {
'wawawawawawawa', 
':3333', 
'I like men', 
'discord disco', 
'OUGH I NEED PUSSYYYYYY', 
'Boots with the fur!', 
'MegazMorez like.. Goat', 
'This is just splash text', 
'This guy is a massive queer', 
'Im blue, if i was green i would die', 
'My balls are blue', 
'Have you tried pressing 7?', 
'Funny stuff happens when you type "blocks" in Stainless',
'Play the birthday bash fnf mod by roofmatt please im being held at gunpoint',
'Vs Mid is a good mod play it',
'Vs. Goon gang: the mod of all time',
'https://uglygoofyahhbluds.com/',
'2321 N Arkansas Ave, Russellville, AR 72802',
'3 Stones with 1 bird',
'youre telling me... that my discord is..disco?',
'truffle block party',
'"Can i love, but i fart?" - Weird "Al" Yankovic',
'Oh my god I cant believe im in Discord Disco',
'Elephant greenscreen effect',
'Oh you got some dogshit, you the Taliban?',
'Jackie stop talking about your penis',
'Canon fact: Scrimblo can eat him',
'dinkleberg dishsoap'
};


function onCreate()
    precacheSound(pauseMusic)
    precacheSound('scrollMenu')
    precacheSound('clickText')

    makeLuaSprite('bgFade', nil, 0, 0)
    makeGraphic("bgFade", 1280, 720, '000000')
    setObjectCamera('bgFade', 'camOther')
    screenCenter('bgFade','xy')
    addLuaSprite('bgFade', true)
    setProperty('bgFade.alpha', 0)

    makeLuaText('splashTxt', 'where did the splash messages go?', 500, 25, 650)
    setTextFont('splashTxt', txtFont)
    setTextColor("splashTxt", "FFFFFF")
    setTextSize("splashTxt", 40)
    setTextAlignment("splashTxt", 'center')
    setObjectCamera("splashTxt", 'camOther')
    setProperty('splashTxt.alpha', 0)
    addLuaText('splashTxt')
end

option = {'Resume', 'Restart', 'Options', 'Bios', 'Awards', 'Exit'}

function onPause()
    openCustomSubstate('pauseState', true);
    return Function_Stop;
end
function onCustomSubstateCreate(name)
    if name == 'pauseState' then
        playSound(pauseMusic, 0, 'pauseSongTag')
        soundFadeIn('pauseSongTag', 15)
        runTimer('loopPauseTag', songEnd, 0)
    end
end
function onCustomSubstateSoundFinished(name)
    if name == 'pauseState' then
        playSound(pauseMusic, 1, 'pauseSongTag')
        runTimer('loopPauseTag', songEnd, 0)
    end
end
function onCustomSubstateUpdate(name)
    if keyJustPressed('back') then
        closePause()
    end
end


function onCustomSubstateCreatePost(name)
    if name == 'pauseState' then

    doTweenAlpha("bgalpha", "bgFade", 0.9, 0.4, 'linear')

    doTweenAlpha('splashTxtAlpha', 'splashTxt', 1, 0.5, 'linear')
    doTweenY("splashTxtMove", "splashTxt", 600, 0.5, 'sineOut')
    setTextString('splashTxt', splashText[getRandomInt(1, #splashText)])

    makeLuaText('resumeTxt', 'Continue Game', 0, -200, 50)
    setTextFont('resumeTxt', txtFont)
    setTextSize("resumeTxt", 50)
    setObjectCamera("resumeTxt", 'camOther')
    setProperty('resumeTxt.alpha', 0)
    setTextAlignment("resumeTxt", 'center')
    addLuaText('resumeTxt')
    doTweenY('resumeTxtPause', 'resumeTxt', 50, 0.5, 'sineOut')
    doTweenAlpha('resumeTxtAlpha', 'resumeTxt', 1, 0.5, 'sineOut')

    makeLuaText('restartTxt', 'Restart Song', 0, -200, 125)
    setTextFont('restartTxt', txtFont)
    setTextSize("restartTxt", 50)
    setObjectCamera("restartTxt", 'camOther')
    setProperty('restartTxt.alpha', 0)
    setTextAlignment("restartTxt", 'center')
    addLuaText('restartTxt')
    doTweenY('restartTxtPause', 'restartTxt', 125, 0.5, 'sineOut')
    doTweenAlpha('restartTxtAlpha', 'restartTxt', 1, 0.5, 'sineOut')

    makeLuaText('optionsTxt', 'Settings', 0, -200, 200)
    setTextFont('optionsTxt', txtFont)
    setTextSize("optionsTxt", 50)
    setObjectCamera("optionsTxt", 'camOther')
    setProperty('optionsTxt.alpha', 0)
    setTextAlignment("optionsTxt", 'center')
    addLuaText('optionsTxt')
    doTweenY('optionsTxtPause', 'optionsTxt', 200, 0.5, 'sineOut')
    doTweenAlpha('optionsTxtAlpha', 'optionsTxt', 1, 0.5, 'sineOut')

    makeLuaText('biosTxt', 'Access Bios', 0, -200, 275)
    setTextFont('biosTxt', txtFont)
    setTextSize("biosTxt", 50)
    setObjectCamera("biosTxt", 'camOther')
    setProperty('biosTxt.alpha', 0)
    setTextAlignment("biosTxt", 'center')
    addLuaText('biosTxt')
    doTweenY('biosTxtPause', 'biosTxt', 275, 0.5, 'sineOut')
    doTweenAlpha('biosTxtAlpha', 'biosTxt', 1, 0.5, 'sineOut')

    makeLuaText('awardsTxt', 'Check Awards', 0, -200, 350)
    setTextFont('awardsTxt', txtFont)
    setTextSize("awardsTxt", 50)
    setObjectCamera("awardsTxt", 'camOther')
    setProperty('awardsTxt.alpha', 0)
    setTextAlignment("awardsTxt", 'center')
    addLuaText('awardsTxt')
    doTweenY('awardsTxtPause', 'awardsTxt', 350, 0.5, 'sineOut')
    doTweenAlpha('awardsTxtAlpha', 'awardsTxt', 1, 0.5, 'sineOut')

    makeLuaText('exitTxt', 'Leave to Menu', 0, -200, 425)
    setTextFont('exitTxt', txtFont)
    setTextSize("exitTxt", 50)
    setObjectCamera("exitTxt", 'camOther')
    setProperty('exitTxt.alpha', 0)
    setTextAlignment("exitTxt", 'center')
    addLuaText('exitTxt')
    doTweenY('exitTxtPause', 'exitTxt', 425, 0.5, 'sineOut')
    doTweenAlpha('exitTxtAlpha', 'exitTxt', 1, 0.5, 'sineOut')

    changeDiscordPresence("Paused", songName..' - ('..difficultyName..')', nil, 0, 0.0)

    playSound('clickText', 0.5)

    end
end

function onCustomSubstateTimerCompleted(tag, loops, loopsLeft)
	if tag == 'loopPauseTag' then
        playSound(pauseMusic, 1, 'pauseSongTag')
	end
end

function onCustomSubstateUpdatePost(name)
    if name == 'pauseState' then
        if keyboardJustPressed('ENTER') and optionSelected == 1 then
            stopSound('pauseSongTag')
            cancelTimer('loopPauseTag')
            closeCustomSubstate();

            for i = 1,#option do
                removeLuaText('option_'..i,false);
            end

            doTweenX('resumeTxtPause', 'resumeTxt', -200, 0.5, 'sineOut')
            doTweenAlpha('resumeTxtAlpha', 'resumeTxt', 0, 0.5, 'sineOut')
            doTweenX('restartTxtPause', 'restartTxt', -200, 0.5, 'sineOut')
            doTweenAlpha('restartTxtAlpha', 'restartTxt', 0, 0.5, 'sineOut')
            doTweenX('optionsTxtPause', 'optionsTxt', -200, 0.5, 'sineOut')
            doTweenAlpha('optionsTxtAlpha', 'optionsTxt', 0, 0.5, 'sineOut')
            doTweenX('biosTxtPause', 'biosTxt', -200, 0.5, 'sineOut')
            doTweenAlpha('biosTxtAlpha', 'biosTxt', 0, 0.5, 'sineOut')
            doTweenX('awardsTxtPause', 'awardsTxt', -200, 0.5, 'sineOut')
            doTweenAlpha('awardsTxtAlpha', 'awardsTxt', 0, 0.5, 'sineOut')
            doTweenX('exitTxtPause', 'exitTxt', -200, 0.5, 'sineOut')
            doTweenAlpha('exitTxtAlpha', 'exitTxt', 0, 0.5, 'sineOut')

            doTweenAlpha("bgalpha", "bgFade", 0, 0.8, 'linear')

            doTweenAlpha('splashTxtAlpha', 'splashTxt', 0, 0.5, 'linear')
            doTweenY("splashTxtMove", "splashTxt", 800, 0.5, 'sineOut')

        end

        if keyboardJustPressed('ENTER') and optionSelected == 2 then
            stopSound('pauseSongTag')
	        playSound('scrollMenu')
            restartSong(false);
        end

        if keyboardJustPressed('ENTER') and optionSelected == 3 then
            runHaxeCode([[
                import options.OptionsState;
                import backend.MusicBeatState;
                game.paused = true; // For lua
                game.vocals.volume = 0;
                MusicBeatState.switchState(new OptionsState());
                if (ClientPrefs.data.pauseMusic != 'None') {
                    FlxG.sound.playMusic(Paths.music(Paths.formatToSongPath(ClientPrefs.data.pauseMusic)), game.modchartSounds('pauseMusic').volume);
                    FlxTween.tween(FlxG.sound.music, {volume: 1}, 0.8);
                    FlxG.sound.music.time = game.modchartSounds('pauseMusic').time;
                }
                OptionsState.onPlayState = true;
            ]])
        end

        if keyboardJustPressed('ENTER') and optionSelected == 4 then
            runHaxeCode([[
                import states.BiosMenuState;
                import backend.MusicBeatState;
                game.paused = true; // For lua
                game.vocals.volume = 0;
                MusicBeatState.switchState(new BiosMenuState());
                if (ClientPrefs.data.pauseMusic != 'None') {
                    FlxG.sound.playMusic(Paths.music(Paths.formatToSongPath(ClientPrefs.data.pauseMusic)), game.modchartSounds('pauseMusic').volume);
                    FlxTween.tween(FlxG.sound.music, {volume: 1}, 0.8);
                    FlxG.sound.music.time = game.modchartSounds('pauseMusic').time;
                }
                BiosMenuState.onPlayState = true;
            ]])
        end

        if keyboardJustPressed('ENTER') and optionSelected == 5 then
            runHaxeCode([[
                import states.AchievementsMenuState;
                import backend.MusicBeatState;
                game.paused = true; // For lua
                game.vocals.volume = 0;
                MusicBeatState.switchState(new AchievementsMenuState());
                if (ClientPrefs.data.pauseMusic != 'None') {
                    FlxG.sound.playMusic(Paths.music(Paths.formatToSongPath(ClientPrefs.data.pauseMusic)), game.modchartSounds('pauseMusic').volume);
                    FlxTween.tween(FlxG.sound.music, {volume: 1}, 0.8);
                    FlxG.sound.music.time = game.modchartSounds('pauseMusic').time;
                }
                AchievementsMenuState.onPlayState = true;
            ]])
        end

        if keyboardJustPressed('ENTER') and optionSelected == 6 then
            stopSound('pauseSongTag')
	        playSound('scrollMenu')
            exitSong(false);
        end

        if optionSelected == 1 then
            doTweenColor('resumeTxtCol', 'resumeTxt', 'A020F0', 0.1, 'linear')
            doTweenColor('restartTxtCol', 'restartTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('optionsTxtCol', 'optionsTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('biosTxtCol', 'biosTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('awardsTxtCol', 'awardsTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('exitTxtCol', 'exitTxt', 'FFFFFF', 0.1, 'linear')

            doTweenX('resumeTxtSelect', 'resumeTxt', 55, 0.1, 'linear')
            doTweenX('restartTxtSelect', 'restartTxt', 50, 0.1, 'linear')
            doTweenX('optionsTxtSelect', 'optionsTxt', 50, 0.1, 'linear')
            doTweenX('biosTxtSelect', 'biosTxt', 50, 0.1, 'linear')
            doTweenX('awardsTxtSelect', 'awardsTxt', 50, 0.1, 'linear')
            doTweenX('exitTxtSelect', 'exitTxt', 50, 0.1, 'linear')

        elseif optionSelected == 2 then
            doTweenColor('resumeTxtCol', 'resumeTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('restartTxtCol', 'restartTxt', 'A020F0', 0.1, 'linear')
            doTweenColor('optionsTxtCol', 'optionsTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('biosTxtCol', 'biosTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('awardsTxtCol', 'awardsTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('exitTxtCol', 'exitTxt', 'FFFFFF', 0.1, 'linear')

            doTweenX('resumeTxtSelect', 'resumeTxt', 50, 0.1, 'linear')
            doTweenX('restartTxtSelect', 'restartTxt', 55, 0.1, 'linear')
            doTweenX('optionsTxtSelect', 'optionsTxt', 50, 0.1, 'linear')
            doTweenX('biosTxtSelect', 'biosTxt', 50, 0.1, 'linear')
            doTweenX('awardsTxtSelect', 'awardsTxt', 50, 0.1, 'linear')
            doTweenX('exitTxtSelect', 'exitTxt', 50, 0.1, 'linear')

        elseif optionSelected == 3 then
            doTweenColor('resumeTxtCol', 'resumeTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('restartTxtCol', 'restartTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('optionsTxtCol', 'optionsTxt', 'A020F0', 0.1, 'linear')
            doTweenColor('biosTxtCol', 'biosTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('awardsTxtCol', 'awardsTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('exitTxtCol', 'exitTxt', 'FFFFFF', 0.1, 'linear')

            doTweenX('resumeTxtSelect', 'resumeTxt', 50, 0.1, 'linear')
            doTweenX('restartTxtSelect', 'restartTxt', 50, 0.1, 'linear')
            doTweenX('optionsTxtSelect', 'optionsTxt', 55, 0.1, 'linear')
            doTweenX('biosTxtSelect', 'biosTxt', 50, 0.1, 'linear')
            doTweenX('awardsTxtSelect', 'awardsTxt', 50, 0.1, 'linear')
            doTweenX('exitTxtSelect', 'exitTxt', 50, 0.1, 'linear')

        elseif optionSelected == 4 then 
            doTweenColor('resumeTxtCol', 'resumeTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('restartTxtCol', 'restartTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('optionsTxtCol', 'optionsTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('biosTxtCol', 'biosTxt', 'A020F0', 0.1, 'linear')
            doTweenColor('awardsTxtCol', 'awardsTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('exitTxtCol', 'exitTxt', 'FFFFFF', 0.1, 'linear')

            doTweenX('resumeTxtSelect', 'resumeTxt', 50, 0.1, 'linear')
            doTweenX('restartTxtSelect', 'restartTxt', 50, 0.1, 'linear')
            doTweenX('optionsTxtSelect', 'optionsTxt', 50, 0.1, 'linear')
            doTweenX('biosTxtSelect', 'biosTxt', 55, 0.1, 'linear')
            doTweenX('awardsTxtSelect', 'awardsTxt', 50, 0.1, 'linear')
            doTweenX('exitTxtSelect', 'exitTxt', 50, 0.1, 'linear')

        elseif optionSelected == 5 then 
            doTweenColor('resumeTxtCol', 'resumeTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('restartTxtCol', 'restartTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('optionsTxtCol', 'optionsTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('biosTxtCol', 'biosTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('awardsTxtCol', 'awardsTxt', 'A020F0', 0.1, 'linear')
            doTweenColor('exitTxtCol', 'exitTxt', 'FFFFFF', 0.1, 'linear')

            doTweenX('resumeTxtSelect', 'resumeTxt', 50, 0.1, 'linear')
            doTweenX('restartTxtSelect', 'restartTxt', 50, 0.1, 'linear')
            doTweenX('optionsTxtSelect', 'optionsTxt', 50, 0.1, 'linear')
            doTweenX('biosTxtSelect', 'biosTxt', 50, 0.1, 'linear')
            doTweenX('awardsTxtSelect', 'awardsTxt', 55, 0.1, 'linear')
            doTweenX('exitTxtSelect', 'exitTxt', 50, 0.1, 'linear')

        elseif optionSelected == 6 then 
            doTweenColor('resumeTxtCol', 'resumeTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('restartTxtCol', 'restartTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('optionsTxtCol', 'optionsTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('biosTxtCol', 'biosTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('awardsTxtCol', 'awardsTxt', 'FFFFFF', 0.1, 'linear')
            doTweenColor('exitTxtCol', 'exitTxt', 'A020F0', 0.1, 'linear')

            doTweenX('resumeTxtSelect', 'resumeTxt', 50, 0.1, 'linear')
            doTweenX('restartTxtSelect', 'restartTxt', 50, 0.1, 'linear')
            doTweenX('optionsTxtSelect', 'optionsTxt', 50, 0.1, 'linear')
            doTweenX('biosTxtSelect', 'biosTxt', 50, 0.1, 'linear')
            doTweenX('awardsTxtSelect', 'awardsTxt', 50, 0.1, 'linear')
            doTweenX('exitTxtSelect', 'exitTxt', 55, 0.1, 'linear')
        end

        if keyboardJustPressed('W') then
            chooseOption(-1)
	        playSound('scrollMenu')
        elseif keyboardJustPressed('S') then
            chooseOption(1)
	        playSound('scrollMenu')
        end
        if keyboardJustPressed('UP') then
            chooseOption(-1)
	        playSound('scrollMenu')
        elseif keyboardJustPressed('DOWN') then
            chooseOption(1)
	        playSound('scrollMenu')
        end
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'loopPauseTag' then
		playSound(pauseMusic, 1, 'pauseSongTag')
	end
end

optionSelected = 1
function chooseOption(choose)
    optionSelected = optionSelected + choose;

    if optionSelected >= #option + 1 then
        optionSelected = 1;
    elseif optionSelected <= 0 then
        optionSelected = #option;
    end
end