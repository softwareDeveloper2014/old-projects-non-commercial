// Project Test000
package lib {
	
	//{  import
	import flash.display.BitmapData;
	import flash.utils.ByteArray;
	//}  END OF import
	
	
	/**
	 * Library contains image BitmapData available through public static properties. Call "initializeLibrary" static method before using Library.
	 * 
	 *
	 * @created 
	 */
	public class Test000Library {
		
		//{  EMBED AND PREPARE
		
		//{   templates
		
		//embedding font notice: use additional parameters when encountering errors 
		// fontWeight="bold", fontStyle="italic",
		
		//[Embed(source="../../res/images/swf.swf",mimeType="application/octet-stream")]
		//public static const swf:Class;
		
		//[Embed(source="../../res/images/image0.jpg")]private static const image0_jpg:Class;
		//public static var image0:BitmapData;
		
		//[Embed(source="../../res/swfLibs/library.swf", symbol="symbol0")]
		//public static const symbol0:Class;
		
		//[Embed(source="../../res/sounds/sound0.mp3")]
		//public static const sound0:Class;
		
		//[Embed(source='../../res/fonts/FONT.ttf', fontName="Font", mimeType="application/x-font-truetype")]
		//public static const font0:String;
		
		//[Embed(systemFont='Verdana', fontName="Verdana", mimeType="application/x-font-truetype")] 
		//public static const font_verdana:String; 
		
		//}   END OF templates
		
		[Embed(source="../../build.txt",mimeType="application/octet-stream")]
		private static const build_txt:Class;
		public static var build:String;
		
		

		
		//}  END OF EMBED AND PREPARE
	
		
		//{  CONSTRUCTOR
		function Test000Library () {throw(new ArgumentError('Library contains images that available through public static properties. Invoke "initialize" static method before using Library.'));}
		//}  END OF CONSTRUCTOR
		
		
		
		
		/**
		 * prepare library for using
		 */
		public static function initialize(completeRef:Function=null):void{
			completeRef_ = completeRef;
			parseBuildNum();
			createBitmaps();
			//processBitmaps();
			initialized();
		}
		private static function initialized():void {
			if (completeRef_ != null) {completeRef_();}
		}
		
		private static function parseBuildNum():void {
			var buildFile:ByteArray = ByteArray(new build_txt());
			build = buildFile.readUTFBytes(buildFile.length);
		}
		
		private static function createBitmaps():void {
			//image0 = new image0_jpg().bitmapData.clone();
		}
		
		private static var completeRef_:Function;
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

// template last modified:11.03.2011_[18#55#10]_[5]]