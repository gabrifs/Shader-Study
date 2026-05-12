Shader "My_Shaders/Grass_Shader"
{
    Properties
    {
        _MainTex("Texture", 2D) = "white" {}
        _Cutout("Cutout", Range(0, 1)) = 0
        _Width("Width", float) = 1
        _Height("Height", float) = 1
        _WindVelocity("Wind Velocity", Range(0, 20)) = 1
    }
    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType" = "CutoutTransparent" }
        LOD 100
        Cull Off

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma geometry geom
            #pragma fragment frag

            #include "UnityCG.cginc"

            // Vertex to Geometry Struct
            struct v2g
            {
                float4 vertex : POSITION;
            };

            // Geometry to Fragment Struct
            struct g2f
            {
                float2 uv : TEXCOORD0;
                float4 vertex : SV_POSITION;
            };

            sampler2D _MainTex;
            float4 _MainTex_ST;

            float _Cutout;
            float _Width;
            float _Height;
            float _WindVelocity;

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
                g2f o;
                float3 v = IN[0].vertex;

                // Here we create the wind direction, if the Vertex's Z is even the direction is float3(0, 0, 1)
                // If the Z is odd, the direction is float3(0, 0, -1)
                float3 wind = (v.z) % 2 == 0 ? float3(0, 0, 1) : float3(0, 0, -1);

                // Here we apply the Cos of Time.y, in order to move the vertices and then
                // Apply our Wind velocity to our calculated wind direction
                wind *= cos(_Time.y * _WindVelocity);

                float3 direction = normalize(float3(cos(v.x), 0, cos(v.z)));
                float3 upVector = float3(0, 1, 0);

                o.vertex = UnityObjectToClipPos(float4(v, 0));
                o.uv = float2(0, 0); // Here we define the UV coordinate for this vertex of the object
                stream.Append(o);

                float3 v1 = v + direction * _Width;
                o.vertex = UnityObjectToClipPos(float4(v1, 0));
                o.uv = float2(1, 0);
                stream.Append(o);

                float3 v2 = v + upVector * _Height + wind; // We add the wind value on our Height to animate it
                o.vertex = UnityObjectToClipPos(float4(v2, 0));
                o.uv = float2(0, 1);
                stream.Append(o);

                float3 v3 = v1 + upVector * _Height + wind; // We add the wind value on our Height to animate it
                o.vertex = UnityObjectToClipPos(float4(v3, 0));
                o.uv = float2(1, 1);
                stream.Append(o);
            }

            fixed4 frag(g2f i) : SV_Target
            {
                fixed4 col = tex2D(_MainTex, i.uv);

                // This creates a cool shadow effect that the lower the UV coordinate, the darker the texture gets
                col.rgb *= i.uv.y;

                // Here we apply the cutout effect for transparency
                clip(col.a - _Cutout);
                return col;
            }
            ENDCG
        }
    }
}
