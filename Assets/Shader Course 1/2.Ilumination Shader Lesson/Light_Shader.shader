Shader "My_Shaders/Light_Shader"
{
    Properties
    {
        _ObjectColor("Object Color", Color) = (1, 1, 1, 1)
        _LColor("Light Color", Color) = (1, 1, 1, 1)

        _Ambient("Ambient", Range(0, 1)) = 0
        _Diffuse("Diffuse", Range(0, 1)) = 0
        _Specular("Specular", Range(0, 10)) = 1
    }
    SubShader
    {
        Tags { "RenderType" = "Opaque" }
        LOD 100

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            #include "UnityCG.cginc"

            float4 _ObjectColor;
            float4 _LColor;
            float _Ambient;
            float _Diffuse;
            float _Specular;

            struct appdata
            {
                float4 vertex : POSITION;
                float3 normal : NORMAL;
            };

            struct v2f
            {
                float4 vertex : SV_POSITION;
                float3 normal : NORMAL;
                float3 wPos : TEXCOORD0;
            };

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.normal = v.normal;
                o.wPos = mul(unity_ObjectToWorld, v.vertex);
                return o;
            }

            fixed4 frag(v2f i) : SV_Target
            {
                // Here we calculate the ambient light's strength
                float4 ambient = _LColor * _Ambient;

                // Here we calculate the diffuse based on the main worldspace directional light position
                float4 diffuse = _LColor * dot(i.normal, _WorldSpaceLightPos0) * _Diffuse;

                // Here we get the reflected vector from the light source to the fragment's normal
                float3 r = reflect(_WorldSpaceLightPos0, i.normal);
                // Here we calculate the normalized value of our view direction using our Worldspace Camera position 
                // minus our fragment's world position
                float3 viewDir = normalize(_WorldSpaceCameraPos - i.wPos);
                // Then we can finally calculate our Specular getting the Product between our reflected vertex and view direction
                float spec = dot(r, viewDir);
                // Here we calculate the maximum value between 0 and our "spec" and elevate to our _Specular property
                // Then we multiply it times our Light Color and get the Specular value
                float4 specular = _LColor * pow(max(0, spec), _Specular);

                fixed4 col = _ObjectColor * (ambient + diffuse + specular);
                return col;
            }
            ENDCG
        }
    }
}
