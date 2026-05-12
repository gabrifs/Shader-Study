# Unity Shaders Study

A personal study project for learning the fundamentals and core concepts of shader programming in Unity, using ShaderLab and CG/HLSL.

The project is organized as a series of self-contained lessons, each with its own scene, shader(s), materials and (when needed) supporting C#/compute scripts, plus a small portfolio piece applying the techniques learned.

## Project Info

- **Engine:** Unity `2020.3.30f1`
- **Render Pipeline:** Built-in Render Pipeline (shaders written with `CGPROGRAM`/`#pragma surface`)
- **Shading languages:** ShaderLab + CG/HLSL, plus standalone Compute Shaders (`.compute`)

## Project Structure

```text
Assets/
├── Shader Course 1/      # Main course - numbered, progressive lessons
│   └── 1..12 .../         # One folder per lesson (scene, shader, materials, scripts)
├── Portfolio/
│   └── PSX Shader/        # PS1-style retro rendering shader showcase
└── 3rd Party/             # Third-party models/textures used in the PSX showcase
```

## Lessons (Shader Course 1)

| # | Lesson | Concepts Covered |
| --- | --- | --- |
| 1 | [First Shader Lesson](Assets/Shader%20Course%201/1.First%20Shader%20Lesson) | Basic unlit vertex/fragment shader, ShaderLab `Properties`, vertex displacement along normals and via sine-wave animation, `Cull Off`/`Cull Front`/`Cull Back` face culling |
| 2 | [Illumination Shader Lesson](Assets/Shader%20Course%201/2.Ilumination%20Shader%20Lesson) | Custom lighting model from scratch — ambient, diffuse and specular terms using world-space normals, light color and view direction |
| 3 | [Transparent Shader Lesson](Assets/Shader%20Course%201/3.Transparent%20Shader%20Lesson) | Surface shaders (`#pragma surface`), alpha blending (`alpha:fade`) vs. alpha cutout (`clip`) transparency |
| 4 | [CGInc Lesson](Assets/Shader%20Course%201/4.CGInc%20Lesson) | Sharing reusable code between shaders via `.cginc` include files (custom UV functions and structs) |
| 5 | [Compute Buffers Lesson](Assets/Shader%20Course%201/5.Compute%20Buffers%20Lesson) | Procedural geometry from `ComputeBuffer` + `Graphics.DrawProceduralNow`, reading vertices via `SV_VertexID` instead of `appdata` |
| 6 | [Geometry Shader Lesson](Assets/Shader%20Course%201/6.Geometry%20Shader%20Lesson) | Geometry shader stage (`#pragma geometry`) — generating a quad (4 vertices) from a single input point using `TriangleStream` |
| 7 | [Grass Shader Lesson](Assets/Shader%20Course%201/7.Grass%20Shader%20Lesson) | Procedural grass blades built per-point via geometry shader, wind sway animation with `_Time`, alpha cutout |
| 8 | [Fire Shader Lesson](Assets/Shader%20Course%201/8.Fire%20Shader%20Lesson) | Particle-style fire effect — a compute shader animates particle positions, a geometry shader builds camera-facing quads, and the fragment shader fades color/alpha over distance |
| 9 | [Compute and Trail Shader Lesson](Assets/Shader%20Course%201/9.Compute%20and%20Trail%20Shader%20Lesson) | Compute-shader-driven trail particle system, billboard quads via geometry shader, distance-based alpha falloff |
| 10 | [Ray Marching Lesson](Assets/Shader%20Course%201/10.Ray%20Marching%20Lesson) | Signed Distance Fields (SDF) and ray marching — rendering a sphere SDF, computing surface normals via gradient sampling, diffuse/specular lighting |
| 11 | [Force Field Shader Lesson](Assets/Shader%20Course%201/11.Force%20Field%20Shader%20Lesson) | Ray-marched SDF sphere combined with view-angle-based transparency for a force-field/shield effect |
| 12 | [Rocket League Grass Lesson](Assets/Shader%20Course%201/12.%20Rocket%20League%20Grass%20Lesson) | Advanced grass shader — per-blade position/direction data via `StructuredBuffer<Point>`, mask texture, wind animation, tiling and UV offsetting |

## Portfolio: PSX Shader

[`Assets/Portfolio/PSX Shader`](Assets/Portfolio/PSX%20Shader) is a small showcase applying the concepts above to recreate a PlayStation 1-style retro look:

- **Vertex snapping/jitter** — vertex positions are floored in clip space based on a `_GeoRes` (geometric resolution) value, recreating the wobbly low-precision transforms of PS1 hardware.
- **Affine texture mapping** — UVs are scaled by `w` before interpolation and divided back out in the fragment shader, reproducing the warped texture look of the original hardware (no perspective-correct interpolation).

The showcase scene (`PSX Showcase.unity`) uses third-party industrial/FPS props from `Assets/3rd Party` to demonstrate the shader on real models.

## Core Concepts Covered

- ShaderLab structure: `Properties`, `SubShader`, `Pass`, `Tags`, `LOD`
- Vertex and fragment shader stages (`CGPROGRAM` / HLSL)
- Surface shaders and the Standard lighting model
- Custom (manual) lighting: ambient, diffuse, specular
- Transparency: alpha blending vs. alpha cutout
- Code reuse across shaders with `.cginc` includes
- Procedural rendering with `ComputeBuffer` and `Graphics.DrawProceduralNow`
- Geometry shaders for runtime mesh generation
- Compute shaders for GPU-side simulation (particles, trails, fire)
- Signed distance fields and ray marching
- Retro PS1-style rendering tricks (vertex snapping, affine texture mapping)

## Getting Started

1. Open the project in Unity `2020.3.30f1` (or a compatible 2020.3 LTS version).
2. Open any lesson's scene under `Assets/Shader Course 1/<lesson folder>/` to see the corresponding shader in action.
3. Select the demo object in each scene to inspect its material and tweak the shader's exposed properties in the Inspector.
