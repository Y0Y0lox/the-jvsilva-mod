function onSelectItem(event) {
    if (event.name.toLowerCase() == "bios") {
        event.cancel(); 
        
        FlxG.sound.play(Paths.sound('menu/confirm'));
        new FlxTimer().start(0.1, function(tmr:FlxTimer) {
            FlxG.switchState(new ModState("BiosState"));
        });
    }
    if (event.name.toLowerCase() == "shop") {
        event.cancel(); 
        
        FlxG.sound.play(Paths.sound('menu/confirm'));
        new FlxTimer().start(0.1, function(tmr:FlxTimer) {
            FlxG.switchState(new ModState("ShopState"));
        });
    }
}
