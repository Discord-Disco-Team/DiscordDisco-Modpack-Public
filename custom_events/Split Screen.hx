//by kornelbut. credit would be neat

import flixel.FlxCamera;
import flixel.FlxObject;
import psychlua.LuaUtils;

var camLeft:FlxCamera;
var camRight:FlxCamera;
var camFollowDad:FlxObject;
var camFollowBf:FlxObject;

var dual:Bool = false;
var swapped:Bool = false;

var camLeftOffsets:Array<Float> = [0, 0];
var camRightOffsets:Array<Float> = [0, 0];
var camLeftZoom:Float = 1;
var camRightZoom:Float = 1;

var camLerpFollow:Bool = false;
var camLerpZooms:Bool = false;

function onCreate() {}

function onCreatePost()
{    
    camLeft = new FlxCamera();
    camLeft.width = FlxG.width/2;
    camRight = new FlxCamera();
    camRight.x = FlxG.width/2;
    camRight.width = FlxG.width/2;

    FlxG.cameras.remove(game.camHUD, false);
    FlxG.cameras.remove(game.camOther, false);
    FlxG.cameras.add(camLeft, false);
    FlxG.cameras.add(camRight, false);
    FlxG.cameras.add(game.camHUD, false);
    FlxG.cameras.add(game.camOther, false);

    camFollowDad = new FlxObject();
    splitCameraPos(false);
    add(camFollowDad);

    camFollowBf = new FlxObject();
    splitCameraPos(true);
    add(camFollowBf);

    camLeft.follow(camFollowDad, Type.getEnum(game.camGame.style).LOCKON, 0);
    camRight.follow(camFollowBf, Type.getEnum(game.camGame.style).LOCKON, 0);

    camLeft.x = -(FlxG.width/2);
    camRight.x = FlxG.width;
    camLeftZoom = defaultCamZoom;
    camRightZoom = defaultCamZoom;
}

function onEvent(n, v1, v2)
{
    if (n == 'Split Screen')
    {
        var values1 = v1.split(',');
        var values2 = v2.split(',');

        var duration = (values1[0] != '' && values1[0] != null ? values1[0] : 1);
        var ease = (values1[1] != '' && values1[1] != null ? values1[1] : 'linear');
        var leftZoom = (values1[2] != '' && values1[2] != null ? values1[2] : defaultCamZoom);
        var rightZoom = (values1[3] != '' && values1[3] != null ? values1[3] : defaultCamZoom);
        var swap = (values1[4] == '' && values1[4] != null ? swapped : values1[4] == 'true');

        var leftX = (values2[0] != '' && values2[0] != null ? values2[0] : 0);
        var leftY = (values2[1] != '' && values2[1] != null ? values2[1] : 0);
        var rightX = (values2[2] != '' && values2[2] != null ? values2[2] : 0);
        var rightY = (values2[3] != '' && values2[3] != null ? values2[3] : 0);
        var lerpThings = (values2[4] != '' && values2[4] != null ? values2[4] == 'true' : false);

        dual = !dual;
        if (dual) swapped = swap;

        FlxTween.cancelTweensOf(camLeft);
        FlxTween.cancelTweensOf(camRight);
        FlxTween.tween(!swapped ? camLeft : camRight, {x: dual ? 0 : -(FlxG.width/2)}, duration, {ease: LuaUtils.getTweenEaseByString(ease)});
        FlxTween.tween(!swapped ? camRight : camLeft, {x: dual ? FlxG.width/2 : FlxG.width}, duration, {ease: LuaUtils.getTweenEaseByString(ease)});

        if (!dual) return;

        splitCameraPos(false, Std.parseFloat(leftX), Std.parseFloat(leftY));
        splitCameraPos(true, Std.parseFloat(rightX), Std.parseFloat(rightY));
        if (swapped && dual)
        {
            camLeft.x = FlxG.width;
            camRight.x = -(FlxG.width/2);
        }
        camLeftZoom = Std.parseFloat(leftZoom);
        camRightZoom = Std.parseFloat(rightZoom);
        camLerpFollow = camLerpZooms = lerpThings;
        if (!camLerpFollow)
        {
            camLeft.followLerp = 999;
            camRight.followLerp = 999;
        }
        if (!camLerpZooms)
        {
            camLeft.zoom = camLeftZoom;
            camRight.zoom = camRightZoom;
        }
    }
}

function splitCameraPos(left, ?x = null, ?y = null)
{
    if (!left)
    {
        if (x != null) camLeftOffsets[0] = x;
        if (y != null) camLeftOffsets[1] = y;
        camFollowDad.setPosition(dad.getMidpoint().x + 150, dad.getMidpoint().y - 100);
        camFollowDad.x += dad.cameraPosition[0] + opponentCameraOffset[0] + camLeftOffsets[0];
        camFollowDad.y += dad.cameraPosition[1] + opponentCameraOffset[1] + camLeftOffsets[1];
    }
    else
    {
        if (x != null) camRightOffsets[0] = x;
        if (y != null) camRightOffsets[1] = y;
        camFollowBf.setPosition(boyfriend.getMidpoint().x - 100, boyfriend.getMidpoint().y - 100);
        camFollowBf.x -= boyfriend.cameraPosition[0] - boyfriendCameraOffset[0] - camRightOffsets[0];
        camFollowBf.y += boyfriend.cameraPosition[1] + boyfriendCameraOffset[1] + camRightOffsets[1];
    }
}

function onUpdate(elapsed)
{
    for (shit in game)
    {
        if (shit.camera == game.camGame && shit.camera != game.camLeft && shit.camera != game.camRight)
            shit.cameras = [camGame, camLeft, camRight];
    }
    
    if (camLerpFollow)
    {
        if(!inCutscene && !paused && !freezeCamera)
        {
            camLeft.followLerp = 0.04 * cameraSpeed * playbackRate;
            camRight.followLerp = 0.04 * cameraSpeed * playbackRate;
        }
        else
        {
            camLeft.followLerp = 0;
            camRight.followLerp = 0;
        }
    }

    if (camLerpZooms && camZooming)
    {
        camLeft.zoom = FlxMath.lerp(camLeftZoom, camLeft.zoom, Math.exp(-elapsed * 3.125 * camZoomingDecay * playbackRate));
        camRight.zoom = FlxMath.lerp(camRightZoom, camRight.zoom, Math.exp(-elapsed * 3.125 * camZoomingDecay * playbackRate));
    }
}

function onPause()
{
    camLeft.followLerp = 0;
    camRight.followLerp = 0;
    return;
}

function onGameOver()
{
    FlxG.cameras.remove(camLeft, false);
    FlxG.cameras.remove(camRight, false);
}