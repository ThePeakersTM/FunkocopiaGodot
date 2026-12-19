shader_type canvas_item;

// Procedural recreation of hypnotize.ogv:
// a red/black logarithmic spiral that spins and pulses,
// with dark-red organic smears drifting in at the edges.
// Put this on a ColorRect (or Sprite2D) that fills the screen.

// Colors sampled from the video
uniform vec4 bright_red : source_color = vec4(0.51, 0.02, 0.055, 1.0);
uniform vec4 mid_red    : source_color = vec4(0.43, 0.016, 0.05, 1.0);
uniform vec4 dark_red   : source_color = vec4(0.255, 0.008, 0.027, 1.0);
uniform vec4 black_col  : source_color = vec4(0.012, 0.0, 0.0, 1.0);

// Set to your ColorRect size ratio (width / height). 1280/720 = 1.7778
uniform float aspect = 1.7778;
uniform float zoom = 1.0;

// Spiral
uniform float tightness = 1.5;     // higher = more bands (fit from the video)
uniform float arms = 1.0;          // number of spiral arms
uniform float spin_speed = 0.477;  // bands flow INWARD toward the center; negative = outward
uniform float phase_offset = 0.45; // matches the video's first frame
uniform float edge_softness = 0.015;

// Pulse (slight breathing of the whole spiral)
uniform float pulse_amount = 0.0;
uniform float pulse_speed = 1.5;

// Edge smears
uniform float blob_strength = 0.65;
uniform float blob_scale = 2.2;
uniform float blob_speed = 0.12;

float hash(vec2 p) {
	p = fract(p * vec2(123.34, 456.21));
	p += dot(p, p + 45.32);
	return fract(p.x * p.y);
}

float vnoise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	float a = hash(i);
	float b = hash(i + vec2(1.0, 0.0));
	float c = hash(i + vec2(0.0, 1.0));
	float d = hash(i + vec2(1.0, 1.0));
	return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

float fbm(vec2 p) {
	float v = 0.0;
	float amp = 0.5;
	for (int i = 0; i < 4; i++) {
		v += amp * vnoise(p);
		p *= 2.0;
		amp *= 0.5;
	}
	return v;
}

void fragment() {
	// Centered coords, y spans -1..1
	vec2 p = (UV - 0.5) * vec2(aspect, 1.0) * 2.0 / zoom;

	// Gentle domain warp so the spiral wobbles a little
	float warp = fbm(p * 0.8 + vec2(TIME * 0.1, -TIME * 0.07));
	p += (warp - 0.5) * 0.05;

	float r = length(p) * (1.0 + pulse_amount * sin(TIME * pulse_speed));
	float a = atan(p.y, p.x);

	// Logarithmic spiral phase
	float phase = log(max(r, 0.0001)) * tightness + a / TAU * arms + TIME * spin_speed + phase_offset;
	float t = fract(phase);

	// Red band for the first half of each period, black for the second
	float red_mask = smoothstep(0.0, edge_softness, t)
		- smoothstep(0.5, 0.5 + edge_softness, t);

	// Red dims toward the edges and the very center goes dark red
	vec3 red = mix(bright_red.rgb, mid_red.rgb, smoothstep(0.7, 1.3, r));
	red = mix(red, dark_red.rgb, smoothstep(1.3, 2.0, r));

	// Dark-red smears that live in the black bands near the edges
	float blobs = fbm(p * blob_scale + vec2(TIME * blob_speed, TIME * blob_speed * 0.6));
	float blob_mask = smoothstep(0.5, 0.68, blobs) * smoothstep(0.6, 1.4, r) * blob_strength;
	vec3 black = mix(black_col.rgb, dark_red.rgb, blob_mask);

	vec3 col = mix(black, red, red_mask);

	// Dark red core
	col = mix(dark_red.rgb, col, smoothstep(0.0, 0.06, r));

	COLOR = vec4(col, 1.0);
}
