//PSX_Default_Structs.cginc
//Created by: Gabriel Franco dos Santos Martins [gabrielfsmartins@gmail.com]
//Created on: 07/02/2022

struct v2f
{
    float2 uv : TEXCOORD0;
    UNITY_FOG_COORDS(1)
    float4 vertex : SV_POSITION;
    float3 texcoord : TEXCOORD2;
};