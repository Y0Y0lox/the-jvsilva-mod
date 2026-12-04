import funkin.gameplay.PlayState;

var pirlIcons:Array<String> = ["pirl", "pirl/pirlalt", "pirl/pirlold", "pirl/pirlktb", "pirl/pirlzero", "pirl/pirloldest"];
var pirlIconIndex:Int = 0;

function update(elapsed:Float) {
    var dad = PlayState.instance.dad;

    if (dad == null || dad.curCharacter.toLowerCase() != "pirl") return;

    if (FlxG.keys.justPressed.NINE) {
        pirlIconIndex = (pirlIconIndex + 1) % pirlIcons.length;
        PlayState.instance.iconP2.setIcon(pirlIcons[pirlIconIndex]);
    }
}