import flixel.util.FlxAxes;

var logo:FlxSprite;

function postCreate() {
	for (spr in titleScreenSprites.members) {
		spr.visible = false;
	}

	logo = new FlxSprite();
	logo.frames = Paths.getFrames("menus/title/logoBumpinDSide");
	logo.animation.addByPrefix("bump", "logo bumpin", 24, false);
	logo.animation.play("bump", true);
	logo.antialiasing = true;
	logo.screenCenter(FlxAxes.X);
	titleScreenSprites.add(logo);
}

function beatHit(curBeat:Int) {
	logo.animation.play("bump", true);
}
