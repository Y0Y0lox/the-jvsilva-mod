import funkin.menus.FreeplayState;
import funkin.menus.MainMenuState;
import funkin.backend.scripting.ModState;

static var nativeFreeplayCategory:String = "jvs";

function preStateSwitch() {
    var next = FlxG.game._requestedState;
    if (Std.isOfType(FlxG.state, MainMenuState) && Std.isOfType(next, FreeplayState)) {
        FlxG.game._requestedState = new ModState("FreeplaySelectState");
    } else if (Std.isOfType(FlxG.state, FreeplayState) && Std.isOfType(next, MainMenuState)) {
        FlxG.game._requestedState = new ModState("FreeplaySelectState");
    }
}

function update(elapsed) {
    if (FlxG.keys.justPressed.F6) {
        FlxG.switchState(new ModState("ShopState"));
    }
}