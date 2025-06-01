shader_type canvas_item;

uniform bool set_color;
uniform vec4 og_color_0 : source_color;
uniform vec4 og_color_1 : source_color;
uniform vec4 og_color_2 : source_color;
uniform vec4 og_color_3 : source_color;
uniform vec4 og_color_4 : source_color;
uniform vec4 new_color_0 : source_color;
uniform vec4 new_color_1 : source_color;
uniform vec4 new_color_2 : source_color;
uniform vec4 new_color_3 : source_color;
uniform vec4 new_color_4 : source_color;

const float precision = 0.1;


vec4 swap_color(vec4 color) {
	vec4 og_colors[5] = vec4[5] (og_color_0, og_color_1, og_color_2, og_color_3, og_color_4);
	vec4 new_colors[5] = vec4[5] (new_color_0, new_color_1, new_color_2, new_color_3, new_color_4);
	for (int i = 0; i <5; i ++) {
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