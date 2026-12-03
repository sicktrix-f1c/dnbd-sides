import flixel.addons.display.FlxBackdrop;

function postCreate() {
	levelDifficulty.visible = deathCounter.visible = false;

	var gridBG:FlxBackdrop = new FlxBackdrop(Paths.image('menus/pause/checkeredBG'));
	gridBG.alpha = 0;
	gridBG.velocity.set(50, 50);
	gridBG.scrollFactor.set();
	insert(2, gridBG);

	levelInfo.font = Paths.font("tomo.otf");
	levelInfo.x += 15;

	FlxTween.tween(gridBG, {alpha: 0.6}, 0.4, {ease: FlxEase.quartInOut});
}
