import flixel.util.FlxStringUtil;
import funkin.game.ComboRating;
import funkin.game.PlayState;

function create() {
	comboRatings = [
		new ComboRating(0, "F", 0xFF583398),
		new ComboRating(0.5, "E", 0xFF643A89),
		new ComboRating(0.7, "D", 0xFF734194),
		new ComboRating(0.8, "C", 0xFF83499F),
		new ComboRating(0.85, "B", 0xFF9350AA),
		new ComboRating(0.9, "A", 0xFFA258B5),
		new ComboRating(0.95, "S", 0xFFB25FC0),
		new ComboRating(1, "S++", 0xFFC266CB),
	];

	// dnb icon bop
	final thingy = 0.88;

	iconP1.setGraphicSize(Std.int(FlxMath.lerp(150, iconP1.width, thingy)), Std.int(FlxMath.lerp(150, iconP1.height, thingy)));
	iconP1.updateHitbox();

	iconP2.setGraphicSize(Std.int(FlxMath.lerp(150, iconP2.width, thingy)), Std.int(FlxMath.lerp(150, iconP2.height, thingy)));
	iconP2.updateHitbox();
	//
}

function postCreate() {
	comboGroup.visible = healthBarBG.visible = false;

	accuracyTxt.font = missesTxt.font = scoreTxt.font = Paths.font("tomo.otf");
	accuracyTxt.size = missesTxt.size = scoreTxt.size = 18;
	accuracyTxt.borderSize = missesTxt.borderSize = scoreTxt.borderSize = 1.25;

	dnbHealthBarBG = new FlxSprite(healthBar.x - 5, healthBar.y - 4).loadGraphic(Paths.image('game/healthBar'));
	dnbHealthBarBG.antialiasing = true;
	dnbHealthBarBG.cameras = [camHUD];
	insert(members.indexOf(healthBar) + 1, dnbHealthBarBG); // this specific piece of code took me forever to figure out. all i had to put was "+ 1"
}

function postUpdate() {
	scoreTxt.text = "Score:" + FlxStringUtil.formatMoney(songScore, false);
	missesTxt.text = "Misses:" + FlxStringUtil.formatMoney(misses, false);
}

function beatHit() {
	// dnb icon bop
	var funny:Float = Math.max(Math.min(healthBar.value, 1.9), 0.1);

	iconP1.setGraphicSize(Std.int(iconP1.width + (50 * (funny + 0.1))), Std.int(iconP1.height - (25 * funny)));
	iconP1.updateHitbox();

	iconP2.setGraphicSize(Std.int(iconP2.width + (50 * ((2 - funny) + 0.1))), Std.int(iconP2.height - (25 * ((2 - funny) + 0.1))));
	iconP2.updateHitbox();
	//
}
