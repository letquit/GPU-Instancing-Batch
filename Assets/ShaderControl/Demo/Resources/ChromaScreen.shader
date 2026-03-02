Shader "ShaderControl/ChromaScreen"
{
	Properties
	{
		_MainTex ("Texture", 2D) = "white" {}
	}
	SubShader
	{
		// No culling or depth
		Cull Off ZWrite Off ZTest Always
		Blend Zero SrcColor

		Pass
		{
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
#pragma multi_compile __ ENABLE_RED_CHANNEL
#pragma multi_compile __ ENABLE_GREEN_CHANNEL
#pragma multi_compile __ ENABLE_BLUE_CHANNEL

			#include "UnityCG.cginc"

			struct appdata
			{
				float4 vertex : POSITION;
			};

			struct v2f
			{
				float4 vertex : SV_POSITION;
			};

			v2f vert (appdata v)
			{
				v2f o;
				o.vertex = UnityObjectToClipPos(v.vertex);
				return o;
			}
			
			fixed4 frag (v2f i) : SV_Target
			{
				fixed4 col = fixed4(1,1,1,1);
				#if !ENABLE_RED_CHANNEL
					col.r = 0;
				#endif
				#if !ENABLE_GREEN_CHANNEL
					col.g = 0;
				#endif
				#if !ENABLE_BLUE_CHANNEL
					col.b = 0;
				#endif
				return col;
			}
			ENDCG
		}
	}
}
