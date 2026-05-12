// We cannot return a array of data using functions, but we can add the "out Type varName[arraySize]" parameter
// in order to populate a array through this function

void Quad(out g2f o[4], float3 v, float height, float width)
{
    // Here we get where the camera view is
    float3 view = normalize(_WorldSpaceCameraPos - v);

    float3 upVector = float3(0, 1, 0);
    // This is our new right vector, it's based on the camera's current position, we also update our up vector
    float3 perpendicularVector = cross(view, upVector);
    upVector = cross(view, perpendicularVector);

    float3 v1 = v - (perpendicularVector / 2) * width;
    o[0].vertex = UnityObjectToClipPos(float4(v1, 0));
    o[0].worldPos = mul(unity_ObjectToWorld, v1);
    o[0].uv = float2 (0, 0);

    float3 v2 = v + (perpendicularVector / 2) * width;
    o[1].vertex = UnityObjectToClipPos(float4(v2, 0));
    o[1].worldPos = mul(unity_ObjectToWorld, v2);
    o[1].uv = float2 (1, 0);

    float3 v3 = v1 + upVector * height;
    o[2].vertex = UnityObjectToClipPos(float4(v3, 0));
    o[2].worldPos = mul(unity_ObjectToWorld, v3);
    o[2].uv = float2 (0, 1);

    float3 v4 = v2 + upVector * height;
    o[3].vertex = UnityObjectToClipPos(float4(v4, 0));
    o[3].worldPos = mul(unity_ObjectToWorld, v4);
    o[3].uv = float2 (1, 1);
}