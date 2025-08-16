shader_type canvas_item;

void fragment() {
	COLOR.rgb = mix(COLOR.rgb, vec3(1.0), 0.2); // Un ligero brillo
	COLOR.a *= sin(TIME * 10.0) * 0.5 + 0.5; // Parpadeo
}
