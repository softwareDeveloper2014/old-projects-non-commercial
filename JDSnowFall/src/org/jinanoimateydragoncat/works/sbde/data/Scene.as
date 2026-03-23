// Project SimpleBitmapDataEngine
package org.jinanoimateydragoncat.works.sbde.data {
	
	//{  import
	import flash.events.Event;
	import flash.events.EventDispatcher;
	import org.jinanoimateydragoncat.works.sbde.events.ExtendedEvent;
	//}  END OF import
	
	
	/**
	 * contains objects list
	 *
	 *
	 * @created 07.12.2011 17:52
	 */
	public class Scene {
		
		//{  CONSTRUCTOR
		
		function Scene () {
		}
		//}  END OF CONSTRUCTOR
		
		
		//{  Objects
		
		public function get_objectsList():Vector.<SceneObject> {
			return objectsList;
		}
		
		public function addObject(object:SceneObject):void {
			if (objectsList.indexOf(object)>-1) {return;}
			objectsList.push(object);
			dispatchEvent(new ExtendedEvent(EVENT_OBJECT_ADDED, object));
		}
		
		public function removeObject(object:SceneObject):void {
			if (objectsList.indexOf(object)>-1) {
				objectsList.splice(objectsList.indexOf(object), 1);
				dispatchEvent(new ExtendedEvent(EVENT_OBJECT_REMOVED, object));
			}
		}
		
		private var objectsList:Vector.<SceneObject> = new Vector.<SceneObject>();
		//}  END OF Objects
		
		
		
		//{  Events
		public static const EVENT_OBJECT_ADDED:String = 'event_object_added';
		public static const EVENT_OBJECT_REMOVED:String = 'event_object_removed';
		//}  END OF Events
		
		
		//{  Service
		public function get_eventDispatcher():EventDispatcher {return eventDispatcher;}
		
		private function dispatchEvent(e:Event):void {eventDispatcher.dispatchEvent(e);}
		
		private var eventDispatcher:EventDispatcher = new EventDispatcher();
		//}  END OF Service
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

