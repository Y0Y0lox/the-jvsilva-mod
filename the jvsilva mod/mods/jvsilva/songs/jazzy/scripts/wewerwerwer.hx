import flixel.text.FlxText;
import flixel.text.FlxTextBorderStyle;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;
import funkin.backend.system.Conductor;

var meterText:FlxText;
var alertText:FlxText;
var alertTween:FlxTween;

var lastBPM:Float = -1;
var lastBeats:Float = -1;
var lastSteps:Int = -1;

function postCreate() {
	meterText = new FlxText(20, 120, 400, "");
	meterText.setFormat(Paths.font("vcr.ttf"), 20, 0xFFFFFFFF, "left", FlxTextBorderStyle.OUTLINE, 0xFF000000);
	meterText.borderSize = 2;
	meterText.cameras = [camHUD];
	add(meterText);

	alertText = new FlxText(0, 160, FlxG.width, "");
	alertText.setFormat(Paths.font("vcr.ttf"), 28, 0xFFFFFF00, "center", FlxTextBorderStyle.OUTLINE, 0xFF000000);
	alertText.borderSize = 2.5;
	alertText.alpha = 0;
	alertText.cameras = [camHUD];
	add(alertText);

	syncMeter(false);
}

function postUpdate(elapsed:Float) {
	syncMeter(true);
}

function syncMeter(showPopup:Bool) {
	var bpm:Float = Conductor.bpm;
	var beats:Float = Conductor.beatsPerMeasure;
	var steps:Int = Conductor.stepsPerBeat;

	var bpmChanged:Bool = (lastBPM != -1 && bpm != lastBPM);
	var sigChanged:Bool = (lastBeats != -1 && (beats != lastBeats || steps != lastSteps));

	lastBPM = bpm;
	lastBeats = beats;
	lastSteps = steps;

	// Note: Codename Engine's Conductor uses beatsPerMeasure (top number)
	// and stepsPerBeat (subdivisions per beat) rather than a musical denominator.
	meterText.text = "BPM: " + bpm + "\nMeter: " + beats + " beats / " + steps + " steps";

	if (showPopup && (bpmChanged || sigChanged)) {
		var msg:String = "";
		if (bpmChanged && sigChanged)
			msg = "BPM -> " + bpm + "  |  Meter -> " + beats + "/" + steps;
		else if (bpmChanged)
			msg = "BPM Change: " + bpm;
		else
			msg = "Meter Change: " + beats + "/" + steps;

		showAlert(msg);
	}
}

function showAlert(msg:String) {
	alertText.text = msg;
	alertText.alpha = 1;
	alertText.y = 160;

	if (alertTween != null) alertTween.cancel();
	alertTween = FlxTween.tween(alertText, {y: 135, alpha: 0}, 1.4, {
		ease: FlxEase.cubeOut,
		startDelay: 0.4
	});
}