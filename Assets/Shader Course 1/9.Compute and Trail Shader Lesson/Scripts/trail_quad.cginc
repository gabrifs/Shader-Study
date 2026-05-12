#define BILLBOARD true

void Quad(out g2f o[4], float3 v, float size)
{
    float3 view = float3(0, 0, 1);
    float3 perpendicularVector = float3 (0.5f, 0, 0);
    float3 upVector = float3(0, 1, 0);

    if (BILLBOARD) 
    {
        view = normalize(_WorldSpaceCameraPos - v);
        perpendicularVector = normalize(cross(view, upVector)) / 2;
        upVector = normalize(cross(view, perpendicularVector));
    }

    float3 v1 = v - perpendicularVector * size;
    o[0].vertex = UnityObjectToClipPos(float4(v1, 0));
    o[0].worldPos = mul(unity_ObjectToWorld, v1);
    o[0].uv = float2 (0, 0);

    float3 v2 = v + perpendicularVector * size;
    o[1].vertex = UnityObjectToClipPos(float4(v2, 0));
    o[1].worldPos = mul(unity_ObjectToWorld, v2);
    o[1].uv = float2 (1, 0);

    float3 v3 = v1 + upVector * size;
    o[2].vertex = UnityObjectToClipPos(float4(v3, 0));
    o[2].worldPos = mul(unity_ObjectToWorld, v3);
    o[2].uv = float2 (0, 1);

    float3 v4 = v2 + upVector * size;
    o[3].vertex = UnityObjectToClipPos(float4(v4, 0));
    o[3].worldPos = mul(unity_ObjectToWorld, v4);
    o[3].uv = float2 (1, 1);
}