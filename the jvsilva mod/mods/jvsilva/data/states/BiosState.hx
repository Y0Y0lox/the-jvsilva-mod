import flixel.text.FlxTextBorderStyle;
import flixel.util.FlxAxes;
import flixel.addons.display.FlxBackdrop;
import flixel.util.FlxColor;
import flixel.FlxSprite;
import flixel.FlxG;
import flixel.text.FlxText;

var data:Dynamic;
var curSelected:Int = 0;
var bg:FlxBackdrop;
var selectedImage:FlxSprite;
var desc:FlxText;
var prevButton:FlxText;
var nextButton:FlxText;
var leftBar:FlxSprite;
var rightBar:FlxSprite;

function create() {
    FlxG.stage.window.title = "The Jvsilva Mod - Bios";
    FlxG.mouse.visible = true;

    data = {
        images: [
            {
                filename: "placeholder",
                title: "JVSilva",
                description: "edit",
                color: "#00FF00",
                antialiasing: true
            },
            {
                filename: "yoyo",
                title: "Y0Y0lox",
                description: "The FCOTA (fattest of them all)! ",
                color: "#00BBFF",
                antialiasing: false
            },
            {
                filename: "placeholder",
                title: "Philooxy",
                description: "edit",
                color: "#FF0000",
                antialiasing: true
            },
            {
                filename: "pirl",
                title: "Pirl",
                description: "edit (im lazy)",
                color: "#800080",
                antialiasing: true
            },
            {
                filename: "paramatt",
                title: "Matt",
                description: "edit",
                color: "#00FF00",
                antialiasing: true
            },
            {
                filename: "anon",
                title: "Anon",
                description: "edit",
                color: "#00FFFF",
                antialiasing: true
            },
            {
                filename: "evildiamond",
                title: "Evil Diamond",
                description: "EVIIIIIIIIIIIIILLLLLL",
                color: "#00008B",
                antialiasing: true
            },
            {
                filename: "lucas",
                title: "Lucas",
                description: ". . .",
                color: "#FF0000",
                antialiasing: true
            },
            {
                filename: "konancho",
                title: "Konan",
                description: "edit",
                color: "#FF6E00",
                antialiasing: true
            },
            {
                filename: "buddy",
                title: "Buddy",
                description: "edit",
                color: "#EABDBC",
                antialiasing: true
            },
            {
                filename: "neighbor",
                title: "The Neighbor",
                description: "edit",
                color: "#a1400b",
                antialiasing: true
            },
            {
                filename: "verity",
                title: "Verity",
                description: "Hey! It's me! It's Verity!",
                color: "#FFBD31",
                antialiasing: true
            },
            {
                filename: "goku",
                title: "Goku",
                description: "Hey! It's me, Goku!",
                color: "#FF6E00",
                antialiasing: true
            },
            {
                filename: "badwart",
                title: "Badware",
                description: "S0ME GUY N4M3D 2011J4X5 TH1NK5 1 570L3 H15 G1RL, BU7 I D0N'7 3VEN KN0W WH0 5H3 15",
                color: "#00FF00",
                antialiasing: true
            },
            {
                filename: "jared",
                title: "Jared",
                description: "edit",
                color: "#4A4A4A",
                antialiasing: true
            },
            {
                filename: "placeholder",
                title: "Sonic",
                description: "edit",
                color: "#00008B",
                antialiasing: true
            },
            {
                filename: "placeholder",
                title: "Bambi",
                description: "edit",
                color: "#00FF00",
                antialiasing: true
            },
            {
                filename: "placeholder",
                title: "Suicide Mouse",
                description: "edit",
                color: "#4A4A4A",
                antialiasing: true
            },
            {
                filename: "placeholder",
                title: "Senpai",
                description: "edit",
                color: "#FF6E00",
                antialiasing: true
            },
            {
                filename: "placeholder",
                title: "Mario",
                description: "edit",
                color: "#FF0000",
                antialiasing: true
            },
            {
                filename: "placeholder",
                title: "The Big Pencil",
                description: "edit",
                color: "#00FF00",
                antialiasing: true
            },
            {
                filename: "placeholder",
                title: "Kikyo",
                description: "WHAAAAAAAAAAAAAAAAAAAAAAAAAAAAT",
                color: "#00BBFF",
                antialiasing: true
            },
            {
                filename: "burgers",
                title: "Burgers",
                description: "edit",
                color: "#FF0000",
                antialiasing: true
            },
            {
                filename: "2011jaxs",
                title: "2011jaxs",
                description: "edit",
                color: "#4A4A4A",
                antialiasing: true
            },
            {
                filename: "Nightmare_animatronic",
                title: "Nightmare",
                description: "edit",
                color: "#4A4A4A",
                antialiasing: true
            }
        ],

        bgSettings: {
            image: "prettycheckers",
            antialiasing: true,
            scale: { width: 1, height: 1 },
            color: "#00FF00",
            velocity: { x: 0, y: 0 }
        },

        textSettings: {
            descFont: "MainMenuFont",
            descSize: 20,
            descBorderColor: "#000000",
            descBorderSize: 1
        }
    };

    curSelected = 0;

    var character = data.images[curSelected];

    var characterColor = character.color != null
        ? FlxColor.fromString(character.color)
        : FlxColor.WHITE;

    bg = new FlxBackdrop(Paths.image('bios/' + data.bgSettings.image));
    bg.antialiasing = data.bgSettings.antialiasing;
    bg.scale.set(data.bgSettings.scale.width, data.bgSettings.scale.height);
    bg.color = characterColor;
    bg.velocity.set(data.bgSettings.velocity.x, data.bgSettings.velocity.y);
    add(bg);

    leftBar = new FlxSprite(0, 0).makeGraphic(40, FlxG.height, FlxColor.BLACK);
    rightBar = new FlxSprite(FlxG.width - 40, 0).makeGraphic(40, FlxG.height, FlxColor.BLACK);

    add(leftBar);
    add(rightBar);

    createNavigationButtons();
    createSelectedCharacterInfo();
}

function update(elapsed:Float) {
    if (bg != null) {
        bg.x += elapsed * 100 * data.bgSettings.velocity.x;
        bg.y += elapsed * 100 * data.bgSettings.velocity.y;
    }

    handleInput();
    updateButtonHighlights();
}

function handleInput() {
    if (controls.BACK) {
        FlxG.switchState(new MainMenuState());
        return;
    }

    if (controls.LEFT_P) {
        selectCharacter(-1);
    } else if (controls.RIGHT_P) {
        selectCharacter(1);
    }

    if (FlxG.mouse.justPressed) {
        if (FlxG.mouse.overlaps(prevButton)) {
            selectCharacter(-1);
        } else if (FlxG.mouse.overlaps(nextButton)) {
            selectCharacter(1);
        }
    }
}

function selectCharacter(direction:Int) {
    if (data.images == null || data.images.length == 0) return;

    curSelected += direction;

    if (curSelected < 0) curSelected = data.images.length - 1;
    if (curSelected >= data.images.length) curSelected = 0;

    updateNavigationButtons();
    updateSelectedCharacterInfo();
    FlxG.sound.play(Paths.sound('menu/scroll'));
}

function createNavigationButtons() {
    var prevCharName = data.images[(curSelected - 1 + data.images.length) % data.images.length].title;
    var nextCharName = data.images[(curSelected + 1) % data.images.length].title;

    prevButton = new FlxText(50, 50, 0, 'Previous: ' + prevCharName, 24);
    prevButton.color = FlxColor.WHITE;
    add(prevButton);

    nextButton = new FlxText(0, 50, 0, 'Next: ' + nextCharName, 24);
    nextButton.color = FlxColor.WHITE;
    nextButton.x = FlxG.width - nextButton.width - 50;
    add(nextButton);
}

function updateNavigationButtons() {
    if (prevButton == null || nextButton == null) return;

    var prevCharName = data.images[(curSelected - 1 + data.images.length) % data.images.length].title;
    var nextCharName = data.images[(curSelected + 1) % data.images.length].title;

    prevButton.text = 'Previous: ' + prevCharName;
    nextButton.text = 'Next: ' + nextCharName;
    nextButton.x = FlxG.width - nextButton.width - 50;
}

function updateButtonHighlights() {
    if (prevButton == null || nextButton == null) return;

    var mouseX = FlxG.mouse.x;
    var mouseY = FlxG.mouse.y;

    if (mouseX >= prevButton.x && mouseX <= prevButton.x + prevButton.width &&
        mouseY >= prevButton.y && mouseY <= prevButton.y + prevButton.height) {
        prevButton.color = FlxColor.YELLOW;
        prevButton.scale.set(1.1, 1.1);
    } else {
        prevButton.color = FlxColor.WHITE;
        prevButton.scale.set(1, 1);
    }

    if (mouseX >= nextButton.x && mouseX <= nextButton.x + nextButton.width &&
        mouseY >= nextButton.y && mouseY <= nextButton.y + nextButton.height) {
        nextButton.color = FlxColor.YELLOW;
        nextButton.scale.set(1.1, 1.1);
    } else {
        nextButton.color = FlxColor.WHITE;
        nextButton.scale.set(1, 1);
    }
}

function updateSelectedCharacterInfo() {
    var character = data.images[curSelected];

    if (selectedImage != null) {
        remove(selectedImage);
        selectedImage = null;
    }

    if (character.filename != null && character.filename != "") {
        selectedImage = new FlxSprite(0, 160, Paths.image('bios/images/' + character.filename));
        selectedImage.antialiasing = character.antialiasing == true;
        var scaleRatio = 300 / selectedImage.height;
        selectedImage.scale.set(scaleRatio, scaleRatio);
        selectedImage.updateHitbox();
        selectedImage.screenCenter(FlxAxes.X);
        add(selectedImage);
    }

    var characterColor = character.color != null
        ? FlxColor.fromString(character.color)
        : FlxColor.WHITE;

    bg.color = characterColor;

    if (desc != null) {
        desc.text = character.description;
        desc.y = 550;
    }
}

function createSelectedCharacterInfo() {
    var character = data.images[curSelected];

    var characterColor = character.color != null
        ? FlxColor.fromString(character.color)
        : FlxColor.WHITE;

    if (character.filename != null && character.filename != "") {
        selectedImage = new FlxSprite(0, 160, Paths.image('bios/images/' + character.filename));
        selectedImage.antialiasing = character.antialiasing == true;
        var scaleRatio = 300 / selectedImage.height;
        selectedImage.scale.set(scaleRatio, scaleRatio);
        selectedImage.updateHitbox();
        selectedImage.screenCenter(FlxAxes.X);
        add(selectedImage);
    }

    desc = new FlxText(50, 550, FlxG.width - 100, character.description, 20, true);
    desc.setFormat(
        Paths.font(data.textSettings.descFont),
        data.textSettings.descSize,
	characterColor,
        "center",
        FlxTextBorderStyle.OUTLINE,
        FlxColor.fromString(data.textSettings.descBorderColor)
    );
    desc.borderSize = data.textSettings.descBorderSize;
    add(desc);
}