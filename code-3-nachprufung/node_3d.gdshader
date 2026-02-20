shader_type spatial;

uniform float wave_strength = 0.3;
uniform float wave_speed = 1.5;
uniform float wave_scale = 3;

void vertex() {
	float wave = sin(VERTEX.x * wave_scale + TIME * wave_speed)
				+ cos(VERTEX.z * wave_scale + TIME * wave_speed * 0.7);

	wave *= wave_strength;
	VERTEX.y += wave;
}

void fragment() {
	float color_wave = (sin(TIME * 0.8 + UV.x * 2.0) + 1.0) * 0.5;

	vec3 deep_blue = vec3(0.0, 0.1, 0.5);
	vec3 light_blue = vec3(0.2, 0.5, 1.0);

	ALBEDO = mix(deep_blue, light_blue, color_wave);

	//pixelated light reflection (to see waves better)
	vec3 normal = normalize(cross(dFdx(VERTEX), dFdy(VERTEX)));
	NORMAL = normal;
}
