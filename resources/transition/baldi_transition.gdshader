shader_type canvas_item;

uniform float progress : hint_range(0.0, 1.0) = 0.0;
uniform float softness : hint_range(0.001, 0.2) = 0.04; // unused, see note
uniform ivec2 image_size = ivec2(1920, 1080);
uniform float scale = 5.0;

// Frame at which each cell of the 3x3 pattern disappears, indexed by x + y * 3:
//   y=0: (0,0)=9  (1,0)=1   (2,0)=6
//   y=1: (0,1)=5  (1,1)=10  (2,1)=2
//   y=2: (0,2)=8  (1,2)=3   (2,2)=7
const int THRESHOLD[9] = int[9](9, 1, 6, 5, 10, 2, 8, 3, 7);

void fragment() {
	ivec2 cell = ivec2(UV * (vec2(image_size) / scale)) % 3;
	int frame = int(round(progress * 10.0));

	vec4 color = texture(TEXTURE, UV);
	color.a *= float(frame < THRESHOLD[cell.x + cell.y * 3]);

	COLOR = color;
}
