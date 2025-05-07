import objects.Character;

var singAnims = ['singLEFT', 'singDOWN', 'singUP', 'singRIGHT'];

var ghostBF:Character;
var ghostGF:Character;
var ghostDad:Character;

var ghostDadTween;
var ghostBFTween;
var ghostGFTween;

function onCreatePost() loadGhost();
function onEvent(n,v1,v2) if (n == 'Change Character') loadGhost();

function onUpdate(e) { // yes
    if (ghostBF != null) ghostBF.holdTimer = 0;
    if (ghostGF != null) ghostGF.holdTimer = 0;
    if (ghostDad != null) ghostDad.holdTimer = 0;
}

var noteLST = 0;
var notePN = 0;
function goodNoteHit(n) {
        if (noteLST == n.strumTime) {
            notePN += 1;
            ghostBF.alpha = 0.85;
            ghostBF.playAnim(singAnims[n.noteData], true);
            ghostBFTween = FlxTween.tween(ghostBF, {alpha: 0}, 0.65, {
                onComplete: function(gbfT:FlxTween) {
                    ghostBFTween = null;
                }
            });
        } else {
            noteLST = n.strumTime;
            notePN = 1;
        }
}

var noteLSTAlt = 0;
var notePNAlt = 0;
function opponentNoteHit(n) {
        if (noteLSTAlt == n.strumTime) {
            notePNAlt += 1;
            ghostDad.alpha = 0.85;
            ghostDad.playAnim(singAnims[n.noteData], true);
            ghostDadTween = FlxTween.tween(ghostDad, {alpha: 0}, 0.65, {
                onComplete: function(gdadT:FlxTween) {
                    ghostDadTween = null;
                }
            });
        } else {
            noteLSTAlt = n.strumTime;
            notePNAlt = 1;
        }
}

function loadGhost() {
    if (ghostBF != null) remove(ghostBF);
    if (ghostGF != null) remove(ghostGF);
    if (ghostDad != null) remove(ghostDad);

    var bfPos = [boyfriend.x, boyfriend.y];
    var dadPos = [dad.x, dad.y];
    var gfPos = [gf.x, gf.y];

    ghostBF = new Character(bfPos[0], bfPos[1], boyfriend.curCharacter, true);
    ghostBF.alpha = .01;
    addBehindBF(ghostBF);

    //ghostGF = new Character(gfPos[0], gfPos[1], gf.curCharacter);
    //ghostGF.alpha = .01;
    //addBehindGF(ghostGF);

    ghostDad = new Character(dadPos[0], dadPos[1], dad.curCharacter);
    ghostDad.alpha = .01;
    addBehindDad(ghostDad);
}