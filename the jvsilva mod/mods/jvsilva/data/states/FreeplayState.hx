//  i fucking hate thiss tate
var categorySongs = [
    "jvs" => ["sharpenized", "fart", "jazzy", "oxygen", "blissfulmatch", "shatteringdefenses"],
    "bw" => ["lofee", "ragdoll", "speed", "wares", "bobicious", "house", "leave the damn internet", "lore", "nomod", "penis-whacker", "ragebait", "soretro", "super fucking happy", "variety", "yoyoupdate", "sharpenlzed"],
    "shit" => ["children", "neighbor"]
];

function postCreate() {
    var wanted = categorySongs.get(nativeFreeplayCategory);
    if (wanted == null) return;
    var oldSongs = songs.copy();
    var oldTexts = grpSongs.members.copy();
    var oldIcons = iconArray.copy();
    var indices = [];
    for (id in wanted) {
        for (i in 0...oldSongs.length) {
            if (oldSongs[i].name.toLowerCase() == id.toLowerCase()) {
                indices.push(i);
                break;
            }
        }
    }
    if (indices.length == 0) {
        trace("No songs matched category: " + nativeFreeplayCategory);
        return;
    }
    for (i in 0...oldTexts.length) grpSongs.remove(oldTexts[i], true);
    for (i in 0...oldSongs.length) {
        if (indices.indexOf(i) == -1) {
            if (oldIcons[i] != null) { remove(oldIcons[i], true); oldIcons[i].destroy(); }
            if (oldTexts[i] != null) oldTexts[i].destroy();
        }
    }
    songs.resize(0);
    iconArray.resize(0);
    for (i in indices) {
        songs.push(oldSongs[i]);
        grpSongs.add(oldTexts[i]);
        iconArray.push(oldIcons[i]);
    }
    curSelected = songs.length - 1;
    changeSelection(1);
    for (i in 0...grpSongs.members.length) grpSongs.members[i].targetY = i - curSelected;
}


// i wanna die - pirl
var lastDisplay:String = "";
var lastIcon:String = "";
var lastSelected:Int = -1;

function postUpdate(elapsed:Float) {
    if (curSong == null || grpSongs == null) return;

    var displayName = curSong.displayName;
    var iconName = curSong.icon;

    if (curSelected != lastSelected || displayName != lastDisplay) {
        grpSongs.members[curSelected].text = displayName;
        lastDisplay = displayName;
        lastSelected = curSelected;
    }

    if (curSelected != lastSelected || iconName != lastIcon) {
        iconArray[curSelected].setIcon(iconName);
        lastIcon = iconName;
    }
}

