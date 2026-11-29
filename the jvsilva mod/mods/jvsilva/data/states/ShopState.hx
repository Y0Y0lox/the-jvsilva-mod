import flixel.FlxSprite;
import flixel.text.FlxText;
import funkin.game.PlayState;
import funkin.menus.MainMenuState;

var shopkeeperX = 180;
var shopkeeperY = 0;
var shopkeeperScale = 1.0;

var items = [];
var coinsText;
var messageText;
var shopkeeper;
var leaving = false;

function create() {
    FlxG.sound.playMusic(Paths.music("shopwhop"), 1.0, true);
    FlxG.mouse.visible = true;

    var bg = new FlxSprite(0, 0);
    bg.loadGraphic(Paths.image("shoppy woppy/placeholder"));
    add(bg);

    shopkeeper = new FlxSprite(shopkeeperX, shopkeeperY);
    shopkeeper.loadGraphic(Paths.image("shoppy woppy/shitkeeper/shit"));
    shopkeeper.scale.set(shopkeeperScale, shopkeeperScale);
    shopkeeper.updateHitbox();
    add(shopkeeper);

    if (FlxG.save.data.shopCoins == null)
        FlxG.save.data.shopCoins = 0;

    if (FlxG.save.data.shopPurchases == null)
        FlxG.save.data.shopPurchases = [];

    addItem("evil", "evil", 100, 700, 25, 0.6, "evil");
    addItem("the big pencil", "song2", 150, 820, 290, 0.6, "normal");

    coinsText = new FlxText(20, 20, 400, "", 28);
    coinsText.color = 0xFF000000;
    add(coinsText);

    messageText = new FlxText(20, 650, 1240, "", 24);
    messageText.color = 0xFF000000;
    add(messageText);

    refreshShop();
}

function addItem(song, icon, price, x, y, scale, difficulty) {
    var sprite = new FlxSprite(x, y);
    sprite.loadGraphic(Paths.image("shoppy woppy/shicons/" + icon));
    sprite.scale.set(scale, scale);
    sprite.updateHitbox();
    add(sprite);

    var priceText = new FlxText(x, y + sprite.height, 200, "", 20);
    priceText.color = 0xFF000000;
    add(priceText);

    items.push({
        song: song,
        price: price,
        difficulty: difficulty,
        sprite: sprite,
        label: priceText
    });
}

function isOwned(song) {
    return FlxG.save.data.shopPurchases.indexOf(song) != -1;
}

function refreshShop() {
    coinsText.text = "Coins: " + FlxG.save.data.shopCoins;

    for (item in items) {
        if (isOwned(item.song)) {
            item.sprite.alpha = 1;
            item.label.text = "PLAY";
        } else {
            item.sprite.alpha = 0.6;
            item.label.text = item.price + " coins";
        }
    }
}

function update(elapsed) {
    if (leaving) return;

    if (FlxG.keys.justPressed.ESCAPE) {
        leaving = true;
        FlxG.mouse.visible = false;
        FlxG.switchState(new MainMenuState());
        return;
    }

    for (item in items) {
        var hovered = FlxG.mouse.overlaps(item.sprite);

        if (hovered && FlxG.mouse.justPressed) {
            selectItem(item);
            break;
        }
    }
}

function selectItem(item) {
    if (isOwned(item.song)) {
        leaving = true;
        FlxG.mouse.visible = false;
        PlayState.loadSong(item.song, item.difficulty);
        FlxG.switchState(new PlayState());
        return;
    }

    if (FlxG.save.data.shopCoins >= item.price) {
        FlxG.save.data.shopCoins -= item.price;
        FlxG.save.data.shopPurchases.push(item.song);
        FlxG.save.flush();

        messageText.text = "Purchased " + item.song + "!";
        refreshShop();
    } else {
        messageText.text = "Not enough coins!";
    }
}

function destroy() {
    FlxG.mouse.visible = false;
}