import funkin.backend.system.framerate.Framerate;
import lime.app.Application;

import openfl.display.Sprite;
import openfl.display.Bitmap;
import openfl.display.BitmapData;

var shittyshitshit:Int;

var windowY:Float = Application.current.window.y;

// At the top of the file
import openfl.Lib;
//later

function postCreate() {
    shittyshitshit = Framerate.debugMode;
    Framerate.debugMode = 0;

    camHUD.visible = false;

    FlxG.mouse.visible = true;

    Application.current.window.borderless = true;
    Application.current.window.opacity = 0;

    Application.current.window.y = windowY * 2.5;

    startSong();
    FlxTween.tween(Application.current.window, { opacity: 1 }, 7.5, { ease: FlxEase.quartInOut });
    FlxTween.tween(Application.current.window, { y: windowY }, 7.5, { ease: FlxEase.quartInOut });
    
    if (FlxG.autoPause == true) {
        FlxG.autoPause = false;
        autopauseWasOn = true;
    };
}

function onCountdown(event) {
    event.cancel();
}

function onGamePause(event) {
    event.cancel();
    var gaySexWindowProp = {
        width: 400,
        height: 410,
        x: 0,
        y: 0,
        title: "Hey There!",
        resizable: false,
        alwaysOnTop: true,
        context: {
            background: 0x1E1E2E
        }
    };
    gaySexWindow = Application.current.createWindow(gaySexWindowProp);


    var bitmap = new Bitmap(BitmapData.fromFile(Paths.image("game/luCAS")));

    bitmap.x = 0;
    bitmap.y = 0;
    bitmap.width = 400;
    bitmap.height = 410;

    gaySexWindow.stage.addChild(bitmap);

}

function destroy() {
    Framerate.debugMode = shittyshitshit;
    Application.current.window.borderless = false;
    Application.current.window.opacity = 1;
    Application.current.window.y = windowY;
    if (autopauseWasOn == true) {
        FlxG.autoPause = true;
    }
}