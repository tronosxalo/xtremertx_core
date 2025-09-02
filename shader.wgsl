// Estructura para la salida del vertex shader
struct VertexOutput {
    @builtin(position) clip_position: vec4<f32>,
    // Coordenadas de textura (UVs) que pasaremos al fragment shader
    @location(0) tex_coords: vec2<f32>,
};

// El vertex shader ahora también calcula las coordenadas de la textura
@vertex
fn vs_main(@builtin(vertex_index) in_vertex_index: u32) -> VertexOutput {
    var out: VertexOutput;
    let x = f32(i32(in_vertex_index) / 2);
    let y = f32(i32(in_vertex_index) % 2);
    out.clip_position = vec4<f32>(
        (x - 0.5) * 2.0,
        (y - 0.5) * -2.0,
        0.0,
        1.0
    );
    out.tex_coords = vec2<f32>(x, 1.0 - y);
    return out;
}

// NUEVO: Definimos nuestra textura y el "sampler" que la leerá
@group(0) @binding(0)
var t_diffuse: texture_2d<f32>;
@group(0) @binding(1)
var s_diffuse: sampler;

// El fragment shader toma un píxel de la textura y lo pone en la pantalla
@fragment
fn fs_main(in: VertexOutput) -> @location(0) vec4<f32> {
    return textureSample(t_diffuse, s_diffuse, in.tex_coords);
}