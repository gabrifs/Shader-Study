Shader "My_Shaders/First_UnlitShader"
{
    Properties
    {
        _MainTex ("Main Texture", 2D) = "white" {}
        _Color ("Color", Color) = (1, 1, 1, 1)
        [Toggle] _ScaleOverTime ("Scale Over Time", int) = 0
        _PositionType ("Position Type", int) = 0
        _Multiplier ("Multiplier", float) = 2.5
        _Intensity ("Intensity", Range(0, 5)) = 1
        _Position ("Position", Vector) = (0, 0, 0, 0)
        _Size("Size", Range(0, 2)) = 1
        _Brightness("_Brightness", Range(0, 10)) = 1
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 100
        Cull Off //Disables the Culling so we can see all sides of the faces at the same time, even the back ones
        // We can use Cull Back, to hide the back side of a face, 
        // And also Cull Front, that will hide the front side of a face
        // The default is to Cull Back

        Pass
        {
            CGPROGRAM
            #pragma vertex vert // Vertex Shading
            #pragma fragment frag // Fragment/Pixel Shading

            // make fog work
            // #pragma multi_compile_fog

            #include "UnityCG.cginc"

            sampler2D _MainTex;
            float4 _MainTex_ST;

            float4 _Color;
            float _Brightness;
            float _Intensity;
            float _Multiplier;
            float _Size;
            bool _ScaleOverTime;
            int _PositionType;

            struct appdata
            {
                float4 vertex : POSITION; // Object's Vertice
                float2 uv : TEXCOORD0; // Object's UV Mapping Coordenate 0
                float3 normal : NORMAL; // Every Vertex has Normal value, which is what points the vertex forward
            };

            struct v2f // v2f = Vertex to Fragment
            {
                float2 uv : TEXCOORD0;
                // UNITY_FOG_COORDS(1)
                float4 vertex : SV_POSITION;
                //float3 normal : NORMAL;
            };


            // This method converts the Vertex "appdata" into a Fragment
            v2f vert (appdata v)
            {
                float4 pos = v.vertex;
                
                if (_PositionType == 1) 
                {
                    // _Time (float4) is preconstructed variable from Unity
                    // Here we set the vertex position multiplied by our _Multiplier and the Absolute value of 
                    // the Sin of the sum, this results in a cool vertex scaling over time effect
                    float sinSum = pos.x + pos.y + pos.z;
                    if (_ScaleOverTime)
                        sinSum += _Time.y;

                    pos *= _Multiplier * abs(sin(sinSum));
                }
                else
                {
                    // Here we set the vertex position adding our Multiplier times our Normal,
                    //This results in the faces moving forward/backwards based on where it's facing
                    float4 normalValue = float4(v.normal, 0);
                    if(_ScaleOverTime)
                        normalValue = float4(v.normal, 0) * abs(sin(_Time.y));

                    pos += _Multiplier * normalValue;
                }

                v2f o;
                o.vertex = UnityObjectToClipPos(pos);
                o.uv = TRANSFORM_TEX(v.uv, _MainTex);
                // UNITY_TRANSFER_FOG(o,o.vertex);
                return o;
            }


            // This method returns the new object color using a texture or pure color
            //fixed4 frag(v2f i) : SV_Target
            float4 frag(v2f i) : SV_Target
            {
                // Here we apply the Main Texture to the Fragment's UV
                // fixed4 col = tex2D(_MainTex, i.uv);

                // Here we do the same thing as above, but now factoring in the selected Color and Intensity values
                //float4 col = tex2D(_MainTex, i.uv) * _Color * _Intensity;

                //Here we calculate the distance between our Vertex UV coordinates between its center
                float d = _Size - distance(i.uv, float2(0.5, 0.5));
                float4 col = _Color * _Intensity * pow(d, _Brightness) * abs(sin(_Time.y));
                
                // apply fog
                // UNITY_APPLY_FOG(i.fogCoord, col);
                return col;
            }
            ENDCG
        }
    }
}
