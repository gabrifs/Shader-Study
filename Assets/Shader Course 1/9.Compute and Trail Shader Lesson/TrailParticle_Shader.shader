Shader "My_Shaders/TrailParticle_Shader"
{
    Properties
    {
        _MainTex("Texture", 2D) = "white" {}
        _Size("Size", float) = 1
        _Color("Color", Color) = (1, 1, 1, 1)
        _Alpha("Alpha", Range(0, 2)) = 0.7
    }
        SubShader
        {
            Tags { "Queue" = "Transparent" "RenderType" = "Transparent" }
            LOD 100
            Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off

            Pass
            {
                CGPROGRAM
                #pragma vertex vert
                #pragma geometry geom
                #pragma fragment frag

                #include "UnityCG.cginc"
                #include "Assets/9.Compute Shader Lesson/Scripts/trail_structs.cginc"
                #include "Assets/9.Compute Shader Lesson/Scripts/trail_quad.cginc"

                sampler2D _MainTex;
                float4 _MainTex_ST;

                float _Size;
                float _Alpha;
                float4 _Color;

                StructuredBuffer<float3> buffer;

                v2g vert(uint id : SV_VertexID)
                {
                    v2g o;
                    o.vertex = float4(buffer[id], 0);
                    return o;
                }

                [maxvertexcount(4)]
                void geom(point v2g IN[1], inout TriangleStream<g2f> stream)
                {
                    // Here we create our g2f array and then use our quad function to generate our mesh
                    g2f o[4];
                    Quad(o, IN[0].vertex, _Size);

                    stream.Append(o[0]);
                    stream.Append(o[1]);
                    stream.Append(o[2]);
                    stream.Append(o[3]);
                }

                fixed4 frag(g2f i) : SV_Target
                {
                    float dist = _Alpha - distance(i.uv, float2(0.5f, 0.5f));
                    fixed4 col = tex2D(_MainTex, i.uv) * _Color;
                    col.a *= clamp(dist, 0, 1); // Clamp prevents negative Alpha values
                    return col;
                }
                ENDCG
            }
        }
}
