using UnityEngine;
using UnityEngine.UI;

namespace ShaderControl {

	[ExecuteAlways]
	public class Effect : MonoBehaviour {

		public Material mat;

		readonly string[] keywords = new string[] {
			"ENABLE_RED_CHANNEL",
			"ENABLE_GREEN_CHANNEL",
			"ENABLE_BLUE_CHANNEL"
		};

        void OnEnable () {
            UpdateImage();
        }

        void LateUpdate () {
			if (!Application.isPlaying) {
				// avoid a material reset when scripts are edited
				UpdateImage();
			}
        }

        void UpdateImage () {
			RawImage image = GetComponent<RawImage>();
			Material mat = image.material;
			mat.shaderKeywords = keywords;
			image.material = mat;
		}
	
	}

}