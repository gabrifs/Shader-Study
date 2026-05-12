Shader "My_Shaders/Fire_Shader"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _Width ("Width", float) = 1
        _Height ("Height", float) = 1
        _Color ("Color", Color) = (1, 1, 1, 1)
        _Intensity ("Intensity", Range(1, 10)) = 10
        _Alpha("Alpha", Range(0, 2)) = 0.7
    }
    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" }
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
            #include "Assets/8.Fire Shader Lesson/Scriptss/fire_structs.cginc"
            #include "Assets/8.Fire Shader Lesson/Scriptss/fire_quad.cginc"

            sampler2D _MainTex;
            float4 _MainTex_ST;
            
            float _Alpha;
            float _Width;
            float _Height;
            float _Intensity;
            float4 _Color;

            StructuredBuffer<float3> buffer;

            v2g vert (uint id : SV_VertexID)
            {
                float3 v = buffer[id];

                v2g o;
                o.vertex = float4(v, 0);
                return o;
            }

            [maxvertexcount(4)]
            void geom(point v2g IN[1], inout TriangleStream<g2f> stream)
            {
                // Here we create our g2f array and then use our quad function to generate our mesh
                g2f o[4];
                Quad(o, IN[0].vertex, _Height, _Width);

                stream.Append(o[0]);
                stream.Append(o[1]);
                stream.Append(o[2]);
                stream.Append(o[3]);
            }

            fixed4 frag(g2f i) : SV_Target
            {
                fixed4 col = tex2D(_MainTex, i.uv);

                // Here we calculate the distance of the object's current height from its starting height
                // and then reduce its alpha (starting from 1) based on its current height
                float dist = _Alpha - distance(i.uv.y, float2(0.5f, 0.5f));
                // Here we calculate the distante of the object's world position and its starting point
                // and then reduce it by one so we can calculate the intensity of the color over time
                float dist_xyz = _Alpha - distance(i.uv.y, float3(0.5f, 0.5f, 0));

                col.rgb *= dist_xyz * _Color * _Intensity; // Apply color change over time
                col.a *= clamp(dist, 0, 1); // Apply alpha change over time
                return col;
            }
            ENDCG
        }
    }
}
