import sys.FileSystem;
import backend.Mods;

using StringTools;

function onSongStart()
{   
    var userTestLol:String = game.boyfriend.curCharacter;

    if ((game.boyfriend.curCharacter == 'BF') || (game.boyfriend.curCharacter == 'bf-discord') || (game.boyfriend.curCharacter == 'Nitro bf')) {
        
        userTestLol = 'BF';

        if (FileSystem.exists("boosts/" + Mods.currentModDirectory + "/songs/" + StringTools.replace(game.curSong.toLowerCase(), " ", "-") + "/Voices-" + userTestLol + ".ogg")) {
            debugPrint('test');
            Paths.voices(game.curSong, userTestLol);
            game.vocals.loadEmbedded(Paths.returnSound(null, StringTools.replace(game.curSong.toLowerCase(), " ", "-") + "/Voices-" + userTestLol, 'songs'));
        }
    } 
    else if (FileSystem.exists("boosts/" + Mods.currentModDirectory + "/songs/" + StringTools.replace(game.curSong.toLowerCase(), " ", "-") + "/Voices-" + userTestLol + ".ogg")) {
        debugPrint('test');
        Paths.voices(game.curSong, userTestLol);
        game.vocals.loadEmbedded(Paths.returnSound(null, StringTools.replace(game.curSong.toLowerCase(), " ", "-") + "/Voices-" + userTestLol, 'songs'));
    }
}