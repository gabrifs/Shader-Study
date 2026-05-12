// This type of file (.cginc) is usefull for us to create functions and thus simplifying the overall code on our shaders
// It can be used on multiple shader files, basically a library of functions

float uvDist(float2 uv) // This function returns the distance of our UV
{
	return distance(float2(0.5, 0.5), uv);
}