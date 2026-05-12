Shader "My_Shaders/CutoutTransparent_Shader"
{
    Properties
    {
        _Color ("Color", Color) = (1,1,1,1)
        _MainTex ("Albedo (RGB)", 2D) = "white" {}
        _Glossiness("Smoothness", Range(0,1)) = 0.5
        _Metallic("Metallic", Range(0,1)) = 0.0

        _Cutout("Cutout", Range(0, 1)) = 0
    }
    SubShader
    {
        // Changed this from "Opaque" to "Transparent" in order for it to properly be tagged as a transparent object
        // "CutoutTransparent" is used mostly for rendering transparent objects based on their textures, like grass
        // Transparent is nice to be used on things like glass and such
        // Using "Queue"="Transparent" is necessary for transparent object, so they don't render behind other objects
        Tags { "Queue"="Transparent" "RenderType"="CutoutTransparent" }
        LOD 200
        Cull Off

        CGPROGRAM
        // Physically based Standard lighting model, and enable shadows on all light types
        // The "alpha:fade" is important, is what will tell the system how the object's alpha will work
        #pragma surface surf Standard fullforwardshadows alpha:fade

        // Use shader model 3.0 target, to get nicer looking lighting
        #pragma target 3.0

        sampler2D _MainTex;

        struct Input
        {
            float2 uv_MainTex;
        };

        half _Glossiness;
        half _Metallic;
        fixed4 _Color;

        float _Cutout;

        void surf (Input IN, inout SurfaceOutputStandard o)
        {
            // Albedo comes from a texture tinted by color
            fixed4 c = tex2D (_MainTex, IN.uv_MainTex) * _Color;
            o.Albedo = c.rgb;
            // Metallic and smoothness come from slider variables
            o.Metallic = _Metallic;
            o.Smoothness = _Glossiness;
            o.Alpha = c.a;
            clip(o.Alpha - _Cutout);
        }
        ENDCG
    }
    FallBack "Diffuse"
}
