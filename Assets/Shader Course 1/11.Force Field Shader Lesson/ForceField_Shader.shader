Shader "My_Shaders/ForceField_Shader"
{
    Properties
    {
        _Color("Color", Color) = (1, 1, 1, 1)
        _LightColor("Light Color", Color) = (1, 1, 1, 1)
        _Center("Center", Vector) = (0, 0, 0, 0)
        _Radius("Radius", Range(0.1, 5)) = 1
        _Diffuse("Diffuse", Range(0, 1)) = 1
        _Specular("Specular", Range(0, 10)) = 2
        _Transparence("Transparence", Range(0, 2)) = 1
        _MinTransparence("Minimum Transparence", Range(0, 1)) = 0
    }
        SubShader
    {
        Tags { "Queue" = "Transparent" "RenderType" = "Transparent" }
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
            float _Transparence;
            float _MinTransparence;
            float4 _Color;
            float4 _LightColor;
            float4 _Center;

            #include "UnityCG.cginc"
            #include "Assets/Shader Course 1/11.Force Field Shader Lesson/Scripts/ForceField_Structs.cginc"
            #include "Assets/Shader Course 1/11.Force Field Shader Lesson/Scripts/ForceField_Functions.cginc"
            #include "Assets/Shader Course 1/11.Force Field Shader Lesson/Scripts/ForceField_Light.cginc"

            v2f vert(appdata v)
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

                    float transparence = dot(-rayDirection, normal);

                    // The closer we get to the center, the more transparent we get
                    // We also use clamp in order to not allow values going above 1 or below 0
                    col.a = clamp(_Transparence - transparence, 0, 1);

                    // Here we make the bottom half transparent
                    if (normal.y < 0)
                        col.a = 0;
                    else
                        col.a += _MinTransparence;
                }

                return col;
            }
            ENDCG
        }
    }
}
