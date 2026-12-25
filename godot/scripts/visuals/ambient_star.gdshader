shader_type canvas_item;
render_mode unshaded;

void fragment() {
 // A soft point leads the streak; its narrow tail dissolves into the sky.
 float width = mix(0.47, 0.08, pow(UV.x, 0.45));
 float cross_section = 1.0 - smoothstep(width * 0.38, width, abs(UV.y - 0.5));
 float end_fade = smoothstep(0.0, 0.065, UV.x) * (1.0 - smoothstep(0.13, 1.0, UV.x));
 COLOR.a *= cross_section * end_fade;
}
