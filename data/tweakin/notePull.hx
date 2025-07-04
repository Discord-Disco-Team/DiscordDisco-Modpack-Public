var easeToUse:(t:Float) -> Float = FlxEase.expoIn;

function onSpawnNote(daNote:Note):Void
{
	if (daNote == null || daNote.mustPress || daNote.isSustainNote)
		return;

	var duration:Float = daNote.strumTime - Conductor.songPosition - 250;
	if (game.songSpeed < 1)
		duration *= game.songSpeed;

	daNote.multSpeed = 2;
	daNote.extraData['MultSpeedTween'] = FlxTween.tween(daNote, {multSpeed: 1}, duration * .001 / game.playbackRate, {
		ease: easeToUse,
		onUpdate: function(_)
		{
			for (sustainNote in daNote.tail)
			{
				sustainNote.multSpeed = daNote.multSpeed;
			}
		}
	});
	return;
}
