Shader "My_Shaders/RayMarching_Shader"
{
    Properties
    {
        _Color("Color", Color) = (1, 1, 1, 1)
        _LightColor("Light Color", Color) = (1, 1, 1, 1)
        _Center("Center", Vector) = (0, 0, 0, 0)
        _Radius("Radius", Range(0.1, 5)) = 1
        _Diffuse("Diffuse", Range(0, 1)) = 1
        _Specular("Specular", Range(0, 10)) = 2
        _Displacement("Displacement", Range(0, 20)) = 0
    }
    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" }
        LOD 100
        Blend SrcAlpha OneMinusSrcAlpha

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            // Adding the variables before our #include calls, will allow any other included code to access them
            float _Radius;
            float _Diffuse;
            float _Specular;
            float _Displacement;
            float4 _Color;
            float4 _LightColor;
            float4 _Center;

            #include "UnityCG.cginc"
            #include "Assets/Shader Course 1/10.Ray Marching Lesson/Scripts/RayMarching_Structs.cginc"
            #include "Assets/Shader Course 1/10.Ray Marching Lesson/Scripts/RayMarching_Functions.cginc"
            #include "Assets/Shader Course 1/10.Ray Marching Lesson/Scripts/RayMarching_Light.cginc"

            v2f vert (appdata v)
            {
                v2f o;
                o.wPos = mul(unity_ObjectToWorld, v.vertex); // Here we calculate the vertex's world position
                o.vertex = UnityObjectToClipPos(v.vertex);
                return o;
            }

            float4 frag(v2f i) : SV_Target
            {
                float3 pos;
                float4 col = float4(0, 0, 0, 0);
                float3 rayOrigin = _WorldSpaceCameraPos;
                float3 rayDirection = normalize(i.wPos - _WorldSpaceCameraPos);
                int rm = raymarching(rayOrigin, rayDirection, pos);

                if (rm == 1) 
                {
                    float3 normal = calculate_normal(pos);

                    float lightCalculation = 
                        (_LightColor * light_diffuse(normal) * _Diffuse) +
                        (_LightColor * light_specular(normal, i.wPos) * _Specular);

                    col = _Color;
                    col.rgb += lightCalculation;
                }

                return col;
            }
            ENDCG
        }
    }
}
