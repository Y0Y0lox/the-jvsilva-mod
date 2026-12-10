var drainAmount:Float = 0.02;
var minHealth:Float = 0.10;
var drainSustains:Bool = false;

function onDadHit(event) {
    if (!drainSustains && event.note != null && event.note.isSustainNote)
        return;

    if (health <= minHealth) {
        event.healthGain = 0;
        return;
    }
    
    event.healthGain = Math.min(drainAmount, health - minHealth);
}
