//  i fucking hate thiss tate
var categorySongs = [
    "jvs" => ["sharpenized", "fart", "jazzy", "oxygen", "blissfulmatch", "shatteringdefenses"],
    "bw" => ["lofee", "ragdoll", "ragdollin", "silliness", "speed", "wares", "bobicious", "faker", "pencil-dodging-old", "house", "ate", "lore", "nomod", "penis-whacker", "ragebait", "soretro", "variety", "yoyoupdate", "sharpenlzed"],
    "shit" => ["fagtorial", "ball-licker-sex-420", "children", "yarrrrrrrr", "neighbor", "neighbor-2", "neighbor-3", "in-the-house",  "leave the damn internet", "super fucking happy"]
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

// i wanna die send help (and matt) - pirl
var lastDisplay:String = "";
var lastIcon:String = "";
var lastSelected:Int = -1;
var lastDifficulty:Int = -1;
var lastCategory:String = null;
var savedVariant:Null<String> = null;
var savedDifficulty:String = "";
var lastIconSelected:Int = -1;

function postUpdate(elapsed:Float) {
    if (curSong == null || grpSongs == null) return;

    if (nativeFreeplayCategory != lastCategory) {
        lastCategory = nativeFreeplayCategory;
        savedVariant = curSong.variant;
        savedDifficulty = curDifficulties[curDifficulty];
        lastSelected = curSelected;
        lastDifficulty = curDifficulty;
        lastDisplay = "";
        lastIcon = "";
        lastIconSelected = -1;
    } else if (curSelected != lastSelected) {
        var variantIndex = -1;

        for (i in 0...curDiffMetaKeys.length) {
            if (curDiffMetaKeys[i] == savedVariant) {
                if (curDifficulties[i] == savedDifficulty) {
                    variantIndex = i;
                    break;
                }
                if (variantIndex == -1) variantIndex = i;
            }
        }

        if (variantIndex != -1 && variantIndex != curDifficulty) {
            changeDiff(variantIndex - curDifficulty, true);
        }

        lastSelected = curSelected;
        lastDifficulty = curDifficulty;
    } else if (curDifficulty != lastDifficulty) {
        savedVariant = curSong.variant;
        savedDifficulty = curDifficulties[curDifficulty];
        lastDifficulty = curDifficulty;
    }

    var displayName = curSong.displayName;
    var iconName = curSong.icon;

    if (curSelected < grpSongs.members.length) {
        if (displayName != lastDisplay || curSelected != lastSelected) {
            grpSongs.members[curSelected].text = displayName;
            lastDisplay = displayName;
        }
    }

    if (curSelected < iconArray.length && iconArray[curSelected] != null) {
        if (iconName != lastIcon || curSelected != lastIconSelected) {
            iconArray[curSelected].setIcon(iconName);
            lastIcon = iconName;
            lastIconSelected = curSelected;
        }
    }
}

