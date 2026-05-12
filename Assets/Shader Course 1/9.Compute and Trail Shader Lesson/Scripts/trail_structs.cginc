// This is the structure of data we get from Fire.cs for each Vertex
struct Data
{
    float3 pos;
    float vel;
};

// This is the structure for converting a vertex to a geometry
struct v2g
{
    float4 vertex : SV_POSITION;
};

// This is the structure for converting a geometry into a fragment
struct g2f
{
    float2 uv : TEXCOORD0;
    float4 vertex : SV_POSITION;
    float3 worldPos : TEXCOORD1;
};