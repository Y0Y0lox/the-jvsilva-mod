import funkin.menus.FreeplayState;
import funkin.menus.MainMenuState;
import funkin.backend.scripting.ModState;
import lime.app.Application;

static var nativeFreeplayCategory:String = "jvs";

var redirectStates:Map<FlxState, String> = [
    TitleState => "penisSucker"
];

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

function postStateSwitch() {
    var baseTitle = "The Jvsilva Mod";
    var state = FlxG.state;

    if (Std.isOfType(state, TitleState)) {
        Application.current.window.title = baseTitle + " - Title Screen";
    } else if (Std.isOfType(state, MainMenuState)) {
        Application.current.window.title = baseTitle + " - Main Menu";
    } else if (Std.isOfType(state, FreeplayState)) {
        Application.current.window.title = baseTitle + " - Freeplay";
    } else if (Std.isOfType(state, PlayState)) {
        var songName = PlayState.SONG != null ? PlayState.SONG.meta.displayName : "Playing";
        Application.current.window.title = baseTitle + " - Currently Playing - " + songName;
    } else if (Std.isOfType(state, ModState)) {
        switch (state.scriptName) {
            case "BiosState":
                Application.current.window.title = baseTitle + " - Character Bios";
            case "FreeplaySelectState":
                Application.current.window.title = baseTitle + " - Freeplay (Selection)";
            case "ShopState":
                Application.current.window.title = baseTitle + " - Shop";
            default:
                Application.current.window.title = baseTitle;
        }
    } else {
        Application.current.window.title = baseTitle;
    }
}