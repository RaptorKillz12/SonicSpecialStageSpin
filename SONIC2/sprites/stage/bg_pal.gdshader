shader_type canvas_item;

uniform bool set_color;
uniform vec4 og_color_0 : source_color;
uniform vec4 og_color_1 : source_color;
uniform vec4 new_color_0 : source_color;
uniform vec4 new_color_1 : source_color;

const float precision = 0.1;


vec4 swap_color(vec4 color) {
	vec4 og_colors[2] = vec4[2] (og_color_0, og_color_1);
	vec4 new_colors[2] = vec4[2] (new_color_0, new_color_1);
	for (int i = 0; i <2; i ++) {
		if (distance(color, og_colors[i]) <= precision){
			return new_colors[i];
		}
	}
	return color;
}


void fragment() {
	if (set_color) {
		COLOR = swap_color(texture(TEXTURE, UV));
	}
}