import flixel.text.FlxText;

var coinReward = 25;
var rewarded = false;

function onSongEnd() {
    if (rewarded) return;
    rewarded = true;

    if (FlxG.save.data.shopCoins == null)
        FlxG.save.data.shopCoins = 0;

    FlxG.save.data.shopCoins += coinReward;
    FlxG.save.flush();

    var rewardText = new FlxText(0, 0, 0, "25 coins rewarded.", 32);
    rewardText.color = 0xFF00BBFF;
    rewardText.scale.set(0.5, 0.5);
    rewardText.updateHitbox();
    rewardText.screenCenter(FlxAxes.X);
    rewardText.y = FlxG.height - rewardText.height - 20;
    rewardText.cameras = [camHUD];
    add(rewardText);
}