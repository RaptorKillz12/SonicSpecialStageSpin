shader_type canvas_item;

uniform float frame;

uniform sampler2D SCREEN_TEXTURE: hint_screen_texture, filter_nearest;

void fragment() {
	vec3 n_out6p0 = vec3(SCREEN_UV, 0.0);

	vec3 n_out7p0;

	float n_out7p1;
	{
		vec4 _tex_read = textureLod(SCREEN_TEXTURE, n_out6p0.xy, 0.0);
		n_out7p0 = _tex_read.rgb;
		n_out7p1 = _tex_read.a;
	}

	float n_out35p0 = frame;

	float n_in17p1 = 1.00000;
	float n_out17p0 = n_out35p0 - n_in17p1;

	float n_in30p1 = 0.50000;
	float n_out30p0 = n_out35p0 - n_in30p1;

	vec3 n_out9p0 = vec3(n_out17p0, n_out30p0, n_out35p0);

	vec3 n_out8p0 = min(n_out7p0, n_out9p0);

	COLOR.rgb = n_out8p0;
}