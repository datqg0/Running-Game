Shader "Skybox/GradientSkybox"
{
    Properties
    {
        _TopColor    ("Top Color", Color)    = (0.15, 0.55, 0.95, 1)
        _HorizonColor("Horizon Color", Color) = (0.75, 0.92, 1.0, 1)
        _BottomColor ("Bottom Color (below horizon)", Color) = (0.55, 0.75, 0.85, 1)

        _HorizonHeight ("Horizon Height", Range(-0.5, 0.5)) = 0.0
        _TopExponent    ("Top Blend Sharpness", Range(0.1, 10)) = 1.5
        _BottomExponent ("Bottom Blend Sharpness", Range(0.1, 10)) = 3.0

        _SunEnabled ("Show Sun Glow", Float) = 1
        _SunColor   ("Sun Glow Color", Color) = (1, 0.98, 0.85, 1)
        _SunSize    ("Sun Glow Size", Range(0.001, 0.5)) = 0.08
        _SunDir     ("Sun Direction", Vector) = (0.3, 0.4, 0.5, 0)
    }

    SubShader
    {
        Tags { "Queue"="Background" "RenderType"="Background" "PreviewType"="Skybox" }
        Cull Off
        ZWrite Off
        Fog { Mode Off }

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            fixed4 _TopColor;
            fixed4 _HorizonColor;
            fixed4 _BottomColor;

            float _HorizonHeight;
            float _TopExponent;
            float _BottomExponent;

            float  _SunEnabled;
            fixed4 _SunColor;
            float  _SunSize;
            float4 _SunDir;

            struct appdata
            {
                float4 vertex : POSITION;
            };

            struct v2f
            {
                float4 pos : SV_POSITION;
                float3 dir : TEXCOORD0;
            };

            v2f vert (appdata v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.dir = v.vertex.xyz; // direction from center of skybox dome
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                float3 dir = normalize(i.dir);
                float h = dir.y - _HorizonHeight; // height relative to horizon

                fixed4 col;
                if (h >= 0)
                {
                    float t = saturate(pow(h, 1.0 / _TopExponent));
                    col = lerp(_HorizonColor, _TopColor, t);
                }
                else
                {
                    float t = saturate(pow(-h, 1.0 / _BottomExponent));
                    col = lerp(_HorizonColor, _BottomColor, t);
                }

                if (_SunEnabled > 0.5)
                {
                    float3 sunDir = normalize(_SunDir.xyz);
                    float d = saturate(dot(dir, sunDir));
                    float glow = pow(d, 1.0 / max(_SunSize, 0.001) * 0.02);
                    col.rgb += _SunColor.rgb * glow * 0.6;
                }

                return col;
            }
            ENDCG
        }
    }

    Fallback Off
}
