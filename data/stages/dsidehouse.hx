function postCreate() {
	GameOverSubstate.script = 'data/scripts/gameover/bfover';

	if (curSong == 'frontseat') {
		var black:FlxSprite = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		black.screenCenter();
		black.cameras = [camHUD];
		insert(1, black);

		var frontseat:FlxSprite = new FlxSprite().loadGraphic(Paths.image('characters/frontseat'));
		frontseat.screenCenter();
		frontseat.cameras = [camHUD];
		frontseat.scale.set(1.141, 1.141);
		insert(2, frontseat);

		GameOverSubstate.script = 'data/scripts/gameover/daveover';
	}
}
