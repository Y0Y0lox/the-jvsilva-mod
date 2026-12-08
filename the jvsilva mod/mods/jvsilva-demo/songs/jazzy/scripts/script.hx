import funkin.game.Character;

function create()
{
    if (Math.random() < 0.10)
    {
        PlayState.loadSong("B.Y.O.J", "chud");
        FlxG.save.data.byojFound = true;
        FlxG.save.flush();
    }
}