shader_type canvas_item;

uniform float tiempo : hint_range(0.0, 10.0); // Esto se actualizará desde GDScript
uniform vec3 heal_color : source_color = vec3(0.2, 1.0, 0.2); // Verde curativo
uniform float intensidad = 0.8; // Cuánto brilla el efecto
uniform float velocidad = 3.0;  // Qué tan rápido pulsa

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);

    // Brillo tipo pulso (0 a 1 a 0 a 1...)
    float brillo = sin(tiempo * velocidad) * 0.5 + 0.5;

    // Aplicar efecto verde mezclado con el sprite base
    vec3 color_final = mix(tex_color.rgb, heal_color, brillo * intensidad);

    COLOR = vec4(color_final, tex_color.a);
}
