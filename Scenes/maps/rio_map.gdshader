shader_type canvas_item;

uniform float wave_speed = 1.0;
uniform float wave_amplitude = 0.01; // Movimiento suave
uniform float wave_frequency = 15.0;

void fragment() {
    vec2 uv = UV;

    // Aplica una distorsión muy leve y ondulante
    uv.x += sin(UV.y * wave_frequency + TIME * wave_speed) * wave_amplitude;
    uv.y += cos(UV.x * wave_frequency + TIME * wave_speed * 0.5) * wave_amplitude;

    COLOR = texture(TEXTURE, uv) * texture(TEXTURE, UV).a;
}
