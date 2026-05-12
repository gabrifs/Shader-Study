#define MAXSTEPS 30

// This generates our visual sphere on the object that has the material and shader applied
float sphere_sdf(float3 pos)
{
    float displacement = sin(_Displacement * pos.x) * sin(_Displacement * pos.y) * sin(_Displacement * pos.y) * 0.25f;
    float dist = length(pos - _Center) - _Radius + (displacement * cos(_Time.y + pos.x + pos.y + pos.z));
    return dist;
}

// Our main Ray Marching logic
int raymarching(float3 rayOrigin, float3 rayDirection, inout float3 pos)
{
    float total_dist = 0;

    for (int i = 0; i < MAXSTEPS; i++)
    {
        pos = rayOrigin + rayDirection * total_dist;
        float dist = sphere_sdf(pos);

        // If our distance is smaller than our threshold, we return 1 (true) so we can continue our marching
        if (dist < 0.001f)
            return 1;

        // If our distance is above 1000, it means that it's too far and we return 0 (false) in order to stop
        if (dist > 1000)
            return 0;

        total_dist += dist;
    }

    return 0; // In case we don't find anything with our distances, we return 0
}

// This is the function that generates depth perspective
float3 calculate_normal(float3 pos)
{
    float offset = 0.001f;

    float gradient_x = sphere_sdf(float3(pos.x + offset, pos.y, pos.z)) - sphere_sdf(float3(pos.x - offset, pos.y, pos.z));
    float gradient_y = sphere_sdf(float3(pos.x, pos.y + offset, pos.z)) - sphere_sdf(float3(pos.x, pos.y - offset, pos.z));
    float gradient_z = sphere_sdf(float3(pos.x, pos.y, pos.z + offset)) - sphere_sdf(float3(pos.x, pos.y, pos.z - offset));

    float3 normal = float3(gradient_x, gradient_y, gradient_z);
    return normalize(normal);
}