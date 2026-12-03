/* 
	i believe these are optional (since i think codename already calls these
	automatically) BUT ill keep these anyway lol
 */

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.util.FlxMath;

/*  
	you can add more of this variable if you have more stage objects
 */
var bg1:FlxSprite;

/*  
	you can add more of this variable if you want separate speeds for separate objects
 */
var wavy:CustomShader = new CustomShader('wavy');

// timer for the shader thats called in update()
var shaderTmr:Float = 0;

function create() {
	bg1 = stage.stageSprites["3Dvoid_Dsides"];

	bg1.shader = wavy;
}

function update(e:Float) {
	/*
		!DONT mess with this! this is for the shader timer to sync with the update
		elapsed thing!
	 */

	shaderTmr += e;

	// you can mess with math stuff to change the speed of the shader!
	wavy.iTime = shaderTmr * 1.15;
}
