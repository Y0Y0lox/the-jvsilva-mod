import flixel.FlxSprite;

var jsBody = null;
var jsHead = null;
var jsActive = false;

var Frame = 0;
var accumulator = 0.0;
var JumpX = 320.0;
var JumpY = 180.0;
var SizeBody = 0.25;
var SizeHead = 0.01;
var jsDuration = 1.5;

function onEvent(e)
{
    if (e.event.name != "Jumpscare") return;

    endJumpscare();

    var character = Std.string(e.event.params[0]);
    jsDuration = Std.parseFloat(Std.string(e.event.params[1]));

    if (Math.isNaN(jsDuration) || jsDuration <= 0)
        jsDuration = 1.5;

    Frame = 0;
    accumulator = 0;

    JumpX = 320;
    JumpY = 180;

    SizeBody = 0.25;
    SizeHead = 0.01;

    var path = "jumpscares/" + character + "/";

    jsBody = new FlxSprite();
    jsBody.loadGraphic(Paths.image(path + "jumpscare_body"));
    jsBody.cameras = [camHUD];
    jsBody.scrollFactor.set(0, 0);
    jsBody.antialiasing = false;
    add(jsBody);

    jsHead = new FlxSprite();
    jsHead.loadGraphic(Paths.image(path + "jumpscare_head"));
    jsHead.cameras = [camHUD];
    jsHead.scrollFactor.set(0, 0);
    jsHead.antialiasing = false;
    add(jsHead);

    jsActive = true;
    updateJumpscareSprites();
}

function update(elapsed)
{
    if (!jsActive) return;

    accumulator += elapsed * 60;

    while (accumulator >= 1)
    {
        accumulator -= 1;

        // fuck ts
        JumpX += (320 - JumpX) / 5;
        JumpY += (180 - JumpY) / 5;

        SizeBody += ((1.25 - SizeBody) / 10) + 0.005;
        SizeHead += ((1.5 - SizeHead) / 16) + 0.01;

        Frame += 1;
    }

    updateJumpscareSprites();

    if (Frame >= jsDuration * 60)
        endJumpscare();
}

function updateJumpscareSprites()
{
    if (jsBody == null || jsHead == null) return;

    var vibration = (Frame / 5) + 1;
    var frameVal = 1 - (Math.floor(Frame) % 3);

    var offset = Math.round(
        ((frameVal * 2) / vibration) * 80
    ) / 10;

    var s = FlxG.height / 360;

    var centerX = FlxG.width / 2;
    var centerY = FlxG.height / 2;

    jsBody.origin.set(320, 320);
    jsHead.origin.set(320, 320);

    jsBody.scale.set(SizeBody * s, SizeBody * s);
    jsHead.scale.set(SizeHead * s, SizeHead * s);

    jsBody.angle = 0;
    jsHead.angle = -offset;

    jsBody.x = centerX - 320 + (offset * s);
    jsBody.y = centerY - 320;

    jsHead.x = centerX - 320;
    jsHead.y = centerY - 320;
}

function endJumpscare()
{
    jsActive = false;

    if (jsHead != null)
    {
        remove(jsHead);
        jsHead.destroy();
        jsHead = null;
    }

    if (jsBody != null)
    {
        remove(jsBody);
        jsBody.destroy();
        jsBody = null;
    }
}