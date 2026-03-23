// Project SimpleBitmapDataEngine
package org.jinanoimateydragoncat.works.sbde.view {
	
	//{  import
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import org.jinanoimateydragoncat.works.sbde.data.Scene;
	//}  END OF import
	
	
	/**
	 * 
	 *
	 * 
	 * @created 07.12.2011 19:07
	 */
	public class BDBasicViewport extends Bitmap {
		
		//{  CONSTRUCTOR
		
		function BDBasicViewport(scene:Scene, width:uint, height:uint, bgColor:uint=0, sceneXOffset:uint=0, sceneYOffset:uint=0) {
			this.scene=scene;
			bd = new BitmapData(width, height, true, bgColor);
			ox=sceneXOffset;
			oy=sceneYOffset;
			bc=bgColor;
			super(bd);
		}
		//}  END OF CONSTRUCTOR
		
		public function redraw():void {
			bd.fillRect(bd.rect, bc);
			BDBasicRenderer.renderScene(scene, bd, ox, oy);
		}
		
		protected var scene:Scene;
		protected var bd:BitmapData
		protected var bc:uint;
		
		protected var ox:uint;
		protected var oy:uint;
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

