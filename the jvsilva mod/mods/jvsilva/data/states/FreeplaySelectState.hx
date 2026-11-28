// peder

import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import funkin.backend.scripting.ModState;
import funkin.menus.MainMenuState;
import funkin.menus.FreeplayState;
import flixel.FlxG;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;

 
	var freeplayCats:Array<String> = ['jvs', 'bw', 'shit'];
	var curCategory:Int = 0;

	var curSelected:Int = 0;
	var isTweening:Bool = false;

	var BG:FlxSprite;
	var vignette:FlxSprite;

	var categoryIcon:FlxSprite;
	var iconShadow:FlxSprite;

	var tutorialText:FlxText;

	var iconXCenter:Float;
	var iconY:Float;

	function create() {
		BG = new FlxSprite().loadGraphic(Paths.image('menus/menuDesat'));
		BG.screenCenter();
		BG.color = 0xFF4965FF ;
		add(BG);

		vignette = new FlxSprite();
		vignette.makeGraphic(FlxG.width, FlxG.height, 0xAA000000);
		add(vignette);

		iconXCenter = FlxG.width / 2;
		iconY = FlxG.height / 2 - 80;

		iconShadow = new FlxSprite(iconXCenter + 6, iconY + 6);
		iconShadow.alpha = 0.25;
		iconShadow.color = FlxColor.BLACK;
		add(iconShadow);
		categoryIcon = new FlxSprite(iconXCenter, iconY);
		categoryIcon.scale.set(1, 1);
		add(categoryIcon);

		tutorialText = new FlxText(0, FlxG.height - 40, FlxG.width,
			"← / → to change category   |   ENTER to select   |   ESC to return");
		tutorialText.setFormat(Paths.font("vcr.ttf"), 18, FlxColor.WHITE, "center");
		tutorialText.scrollFactor.set();
		tutorialText.alpha = 0.9;
		add(tutorialText);
		FlxTween.tween(tutorialText, { alpha: 0.4 }, 2, { type: 4 });

		if (nativeFreeplayCategory != null) {
            var index = freeplayCats.indexOf(nativeFreeplayCategory);
            if (index >= 0) curSelected = index;
        }
		updateCategoryDisplay(true);

		
	}

	function update(elapsed:Float) {
		if (!isTweening) {
			if (controls.LEFT_P) changeSelection(-1);
			if (controls.RIGHT_P) changeSelection(1);
		}

		if (controls.BACK) {
			FlxG.sound.play(Paths.sound('cancelMenu'));
			FlxG.switchState(new MainMenuState());
		}

		if (controls.ACCEPT && !isTweening) {
			FlxG.sound.play(Paths.sound('confirmMenu'));
			nativeFreeplayCategory = freeplayCats[curSelected];
            FlxG.switchState(new FreeplayState());
		}

		curCategory = curSelected;
		
	}

	function changeSelection(change:Int = 0) {
		if (isTweening || freeplayCats.length <= 1 || change == 0) return;

		var newSelected = (curSelected + change + freeplayCats.length) % freeplayCats.length;
		if (newSelected == curSelected) return;

		isTweening = true;

		var oldX = categoryIcon.x;
		var direction = change > 0 ? 1 : -1;
		var slideDistance = 360 * direction;

		FlxTween.tween(categoryIcon, { x: oldX - slideDistance, alpha: 0 }, 0.3, {
			ease: FlxEase.quadIn,
			onComplete: function(_) {
				curSelected = newSelected;

				var newCat = freeplayCats[curSelected].toLowerCase();

				categoryIcon.loadGraphic(Paths.image('category/' + newCat));
				categoryIcon.updateHitbox();
				categoryIcon.x = oldX + slideDistance;
				categoryIcon.alpha = 0;

				iconShadow.loadGraphic(Paths.image('category/' + newCat));
				iconShadow.updateHitbox();
				iconShadow.x = categoryIcon.x + 6;
				iconShadow.y = categoryIcon.y + 6;

				FlxTween.tween(categoryIcon, { x: oldX, alpha: 1 }, 0.3, {
					ease: FlxEase.quadOut,
					onComplete: function(_) {
						FlxTween.tween(categoryIcon.scale, { x: 1.2, y: 1.2 }, 0.1, {
							ease: FlxEase.circOut,
							onComplete: function(_) {
								FlxTween.tween(categoryIcon.scale, { x: 1, y: 1 }, 0.15, {
									ease: FlxEase.quadIn
								});
								isTweening = false;
								FlxG.sound.play(Paths.sound('scrollMenu'));
							}
						});

						// Animate shadow too
						FlxTween.tween(iconShadow, { x: categoryIcon.x + 6, alpha: 0.25 }, 0.2);
					}
				});
			}
	}); 
	}

	function updateCategoryDisplay(immediate:Bool = false) {
		var curCat:String = freeplayCats[curSelected].toLowerCase();

		// Avoid reloading same image
		if (categoryIcon.graphic != null && categoryIcon.graphic.key == 'category/' + curCat)
			return;

		categoryIcon.loadGraphic(Paths.image('category/' + curCat));
		categoryIcon.updateHitbox();
		categoryIcon.screenCenter();

		iconShadow.loadGraphic(Paths.image('category/' + curCat));
		iconShadow.updateHitbox();
		iconShadow.x = categoryIcon.x + 6;
		iconShadow.y = categoryIcon.y + 6;

		if (immediate) {
			categoryIcon.alpha = 1;
			categoryIcon.scale.set(1, 1);
			iconShadow.alpha = 0.25;
		}
	}
