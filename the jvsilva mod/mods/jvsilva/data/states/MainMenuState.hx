import flixel.FlxSprite;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;
import flixel.util.FlxTimer;
import funkin.backend.FunkinText;

var customBG:FlxSprite;
var previewImage:FlxSprite;

var customMenuTexts:Array<FunkinText> = [];
var uiReady:Bool = false;

var BG_COLOR:Int = 0xFF06B000;
var TEXT_COLOR:Int = 0xFFC4FF0E;

var MENU_X:Float = 40;
var MENU_START_Y:Float = 40;
var MENU_SPACING:Float = 100;
var MENU_FONT_SIZE:Int = 82;

var SELECT_OFFSET_X:Float = 30;
var SELECT_SCALE:Float = 1.12;
var NORMAL_SCALE:Float = 1.0;
var TWEEN_TIME:Float = 0.5;

var PREVIEW_X:Float = 578;
var PREVIEW_Y:Float = 51;
var PREVIEW_W:Float = 612;
var PREVIEW_H:Float = 669;
var PREVIEW_SLIDE_DISTANCE:Float = 300;

function create()
{
    optionShit = [
        "freeplay",
        "gallery",
        "options",
        "credits",
        "bios",
        "shop"
    ];
}

function postCreate()
{
    forceCenterX = false;

    for (item in menuItems.members)
    {
        if (item != null)
        {
            item.visible = false;
            item.alpha = 0;
        }
    }

    customBG = new FlxSprite(0, 0);
    customBG.makeGraphic(FlxG.width, FlxG.height, BG_COLOR);
    customBG.scrollFactor.set(0, 0);
    add(customBG);

    previewImage = new FlxSprite();
    previewImage.scrollFactor.set(0, 0);
    previewImage.antialiasing = true;
    add(previewImage);

    var displayNames:Array<String> = [
        "Freeplay",
        "Gallery",
        "Options",
        "Credits",
        "Bios",
        "Shop"
    ];

    for (i in 0...displayNames.length)
    {
        var text:FunkinText = new FunkinText(
            MENU_X,
            MENU_START_Y + (i * MENU_SPACING),
            0,
            displayNames[i],
            MENU_FONT_SIZE,
            false
        );

        text.setFormat(
            Paths.font("MainMenuFont.ttf"),
            MENU_FONT_SIZE,
            TEXT_COLOR
        );

        text.scrollFactor.set(0, 0);
        text.antialiasing = true;
        text.ID = i;

        add(text);
        customMenuTexts.push(text);
    }

    uiReady = true;

    updateCustomSelection(curSelected, false);
}

function onChangeItem(event)
{
    if (!uiReady)
        return;

    updateCustomSelection(event.value, true);
}

function onSelectItem(event)
{
    if (event.name.toLowerCase() == "gallery")
    {
        event.cancel();

        FlxG.switchState(new ModState("GalleryState"));
    }

    if (event.name.toLowerCase() == "bios")
    {
        event.cancel();

        FlxG.sound.play(Paths.sound("menu/confirm"));

        new FlxTimer().start(0.1, function(tmr:FlxTimer)
        {
            FlxG.switchState(new ModState("BiosState"));
        });
    }

    if (event.name.toLowerCase() == "shop")
    {
        event.cancel();

        FlxG.sound.play(Paths.sound("menu/confirm"));

        new FlxTimer().start(0.1, function(tmr:FlxTimer)
        {
            FlxG.switchState(new ModState("ShopState"));
        });
    }
}

function updateCustomSelection(selected:Int, tween:Bool)
{
    for (i in 0...customMenuTexts.length)
    {
        var item:FunkinText = customMenuTexts[i];

        FlxTween.cancelTweensOf(item);
        FlxTween.cancelTweensOf(item.scale);

        var targetX:Float = MENU_X;
        var targetScale:Float = NORMAL_SCALE;

        if (i == selected)
        {
            targetX += SELECT_OFFSET_X;
            targetScale = SELECT_SCALE;
        }

        if (tween)
        {
            FlxTween.tween(
                item,
                {x: targetX},
                TWEEN_TIME,
                {ease: FlxEase.quintOut}
            );

            FlxTween.tween(
                item.scale,
                {x: targetScale, y: targetScale},
                TWEEN_TIME,
                {ease: FlxEase.quintOut}
            );
        }
        else
        {
            item.x = targetX;
            item.scale.set(targetScale, targetScale);
        }
    }

    updatePreview(selected, tween);
}

function updatePreview(selected:Int, tween:Bool)
{
    if (selected < 0 || selected >= optionShit.length)
        return;

    var imageName:String = optionShit[selected];

    FlxTween.cancelTweensOf(previewImage);

    previewImage.scale.set(1, 1);
    previewImage.loadGraphic(Paths.image("mainmenu/" + imageName));
    previewImage.updateHitbox();

    if (previewImage.width <= 0 || previewImage.height <= 0)
        return;

    var fitScale:Float = Math.min(
        PREVIEW_W / previewImage.width,
        PREVIEW_H / previewImage.height
    );

    previewImage.scale.set(fitScale, fitScale);
    previewImage.updateHitbox();

    var finalX:Float = PREVIEW_X + ((PREVIEW_W - previewImage.width) / 2);
    var finalY:Float = PREVIEW_Y + ((PREVIEW_H - previewImage.height) / 2);

    previewImage.y = finalY;
    previewImage.visible = true;
    previewImage.alpha = 1;

    if (tween)
    {
        previewImage.x = finalX + PREVIEW_SLIDE_DISTANCE;

        FlxTween.tween(
            previewImage,
            {x: finalX},
            TWEEN_TIME,
            {ease: FlxEase.quintOut}
        );
    }
    else
    {
        previewImage.x = finalX;
    }
}