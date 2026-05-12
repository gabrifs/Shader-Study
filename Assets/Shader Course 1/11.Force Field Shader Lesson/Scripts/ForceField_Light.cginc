float light_diffuse(float3 normal)
{
	return dot(normal, _WorldSpaceLightPos0);
}

float light_specular(float3 normal, float wPos)
{
	float3 reflectionVector = normalize(reflect(-_WorldSpaceLightPos0, normal));
	float3 viewVector = normalize(_WorldSpaceCameraPos - wPos);
	float spec = dot(viewVector, reflectionVector);

	return pow(max(spec, 0), 2);
}