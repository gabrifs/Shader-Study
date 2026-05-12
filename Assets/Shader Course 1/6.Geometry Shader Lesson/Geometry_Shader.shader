Shader "My_Shaders/Geometry_Shader"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _Color("Color", Color) = (1, 1, 1, 1)
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 100

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma geometry geom // Here we add the Geometry pipeline stage to our Shader as with the function name "geom"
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
                //float2 uv : TEXCOORD0;
                float4 vertex : SV_POSITION;
            };

            sampler2D _MainTex;
            float4 _MainTex_ST;

            float4 _Color;

            StructuredBuffer<float3> buffer;

            v2g vert (uint id : SV_VertexID)
            {
                v2g o;
                o.vertex = float4(buffer[id], 0);
                return o;
            }

            // We set this function to return "void" because we won't be passing the Geometry info directly through it,
            // like we don on the "vert" function, we'll be adding the geometry value to the "stream"
            [maxvertexcount(4)] // Here we define the maximum amount of vertices that will be returned from this stage
            void geom(point v2g IN[1], inout TriangleStream<g2f> stream)
            {
                g2f o;

                // These are our vectors that will be used to calculate new vertices positions based on a already
                // existent vertex
                float3 rightVector = float3(1, 0, 0);
                float3 upVector = float3(0, 1, 0);

                float3 v = IN[0].vertex;
                o.vertex = UnityObjectToClipPos(v); // Here we apply our new vertex to the geometry object
                stream.Append(o); // Here we append the geometry with the new vertex into our Triangle Stream

                // Then we do the same thing as before, but now creating a new Vertex
                // by using our original vertex + our Right Vector value
                float3 v1 = v + rightVector;
                o.vertex = UnityObjectToClipPos(v1);
                stream.Append(o);

                // Same thing, but now we use our Up Vector value
                float3 v2 = v + upVector;
                o.vertex = UnityObjectToClipPos(v2);
                stream.Append(o);

                float3 v3 = v1 + upVector; // v2 + rightVector would also work
                o.vertex = UnityObjectToClipPos(v3);
                stream.Append(o);

                // Important: If we're using the geometry logic, we need to set our vertices using "UnityObjectToClipPos" 
                // on this stage only, doing this on the v2g stage will result on broken positions
            }

            fixed4 frag(g2f i) : SV_Target
            {
                fixed4 col = _Color; //tex2D(_MainTex, i.uv);
                return col;
            }
            ENDCG
        }
    }
}
