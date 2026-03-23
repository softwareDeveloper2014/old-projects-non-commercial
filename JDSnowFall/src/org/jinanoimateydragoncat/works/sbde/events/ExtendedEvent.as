// Project SimpleBitmapDataEngine
package org.jinanoimateydragoncat.works.sbde.events{
	
	//{  import
	import flash.events.Event;
	//}  END OF import
	
	
	/**
	 * 
	 *
	 * 
	 * @created 07.12.2011 18:02
	 */
	public class ExtendedEvent extends Event {
		
		//{  CONSTRUCTOR
		
		function ExtendedEvent (type:String, data:Object) {
			super(type);
			data_ = data;
		}
		//}  END OF CONSTRUCTOR
		
		public function getData():Object {return data_;}
		
		private var data_:Object;
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

