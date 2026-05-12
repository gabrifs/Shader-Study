struct v2g
{
    float4 dir : TEXCOORD0;
    float4 vertex : SV_POSITION;
};

struct g2f 
{
    float2 uv : TEXCOORD0;
    float4 vertex : SV_POSITION;
    float3 wPos : TEXCOORD1;
};

struct Point
{
    float3 pos;
    float3 dir;
};