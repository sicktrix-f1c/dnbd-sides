// Automatically converted with https://github.com/TheLeerName/ShadertoyToFlixel

#pragma header

#define iResolution vec3(openfl_TextureSize, 0.)
uniform float iTime;
#define iChannel0 bitmap
#define texture flixel_texture2D

// end of ShadertoyToFlixel header

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    // Normalize coordinates
    vec2 uv = fragCoord.xy / iResolution.xy;

    // Time, frequency, speed, amplitude (you can tweak these)
    float uTime = iTime;
    float uFrequency = 5.0;
    float uSpeed = 2.0;
    float uWaveAmplitude = 0.01;

    // Apply sine wave distortion
    float offsetX = sin(uv.y * uFrequency + uTime * uSpeed) * (uWaveAmplitude / (uv.x * uv.y + 0.01));
    float offsetY = sin(uv.x * uFrequency - uTime * uSpeed) * (uWaveAmplitude / (uv.y * uv.x + 0.01));
    uv.x += offsetX;
    uv.y += offsetY;

    fragColor = texture(iChannel0, uv);
}

void main() {
	mainImage(gl_FragColor, openfl_TextureCoordv*openfl_TextureSize);
}