function onEvent(e) {
    if (e.event.name != "Test Transition") return;
    
    var shitfucker = new FlxSprite();
    shitfucker.loadGraphic(Paths.image("testing"));

    shitfucker.setGraphicSize(Std.int(FlxG.width * 1.5), FlxG.height);
    shitfucker.updateHitbox();

    shitfucker.cameras = [camHUD];
    shitfucker.scrollFactor.set(0, 0);

    shitfucker.x = -shitfucker.width;
    shitfucker.y = 0;

    insert(members.length, shitfucker);

    var bbbbb = e.event.params[0];

    if (bbbbb == null)
        bbbbb = 4;

    var fuckTime = (Conductor.stepCrochet * bbbbb) / 1000;

    FlxTween.tween(shitfucker, {
        x: FlxG.width
    }, fuckTime, {
        ease: FlxEase.linear,

        onComplete: function(fuckOffScreen) {
            remove(shitfucker, true);
            shitfucker.destroy();
        }
    });
}