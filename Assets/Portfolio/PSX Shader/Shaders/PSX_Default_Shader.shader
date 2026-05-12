// Upgrade NOTE: replaced 'mul(UNITY_MATRIX_MVP,*)' with 'UnityObjectToClipPos(*)'

//PSX_Default_Shader.shader
//Created by: Gabriel Franco dos Santos Martins [gabrielfsmartins@gmail.com]
//Created on: 07/02/2022
//Kudos to Keijiro Takahashi (github.com/keijiro - https://www.keijiro.tokyo/) for the jittering effect!

Shader "PSX/PSX_Default_Shader"
{
    Properties
    {
        _Color("Color", Color) = (1, 1, 1, 1)
        _MainTex ("Texture", 2D) = "white" {}
        _GeoRes ("Geometric Resolution", Float) = 40
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 100

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog

            #include "UnityCG.cginc"
            #include "PSX_Shader Scripts/PSX_Shader_Structs.cginc"
            #include "PSX_Shader Scripts/PSX_Shader_Functions.cginc"

            sampler2D _MainTex;
            float4 _MainTex_ST;

            float4 _Color;
            float _GeoRes;

            v2f vert (appdata_base v)
            {
                v2f o;

                //Here we created the jitter logic using our Geometry Resolution
                float4 wp = mul(UNITY_MATRIX_MV, v.vertex);
                wp.xyz = floor(wp.xyz * _GeoRes) / _GeoRes;

                //Here we apply the jitter to the vertex
                float4 sp = mul(UNITY_MATRIX_P, wp);
                o.vertex = sp;

                float2 uv = TRANSFORM_TEX(v.texcoord, _MainTex);
                o.texcoord = float3(uv * sp.w, sp.w);

                UNITY_TRANSFER_FOG(o, o.vertex);
                return o;
            }

            fixed4 frag(v2f i) : SV_Target
            {
                float2 uv = i.texcoord.xy / i.texcoord.z;
                fixed4 col = tex2D(_MainTex, uv) * _Color; // Divided by i.vertex.w undo the perspective calculation
                UNITY_APPLY_FOG(i.fogCoord, col);
                return col;
            }
            ENDCG
        }
    }
}
