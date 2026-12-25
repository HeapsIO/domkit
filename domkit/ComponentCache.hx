package domkit;

#if macro
#if haxe6
typedef ComponentCache = haxe.macro.TypeCache<MetaComponent>;
#else
// same API as haxe.macro.TypeCache
class ComponentCache {

	var values = new Map<String, MetaComponent>();

	public function new() {
	}

	static function key( t : haxe.macro.Type ) {
		return switch( t ) {
		case TInst(c, _): c.toString();
		default: null;
		}
	}

	public function setCurrent( value : MetaComponent ) {
		values.set(key(haxe.macro.Context.getLocalType()), value);
	}

	public function tryGet( t : haxe.macro.Type ) : MetaComponent {
		var k = key(t);
		if( k == null ) return null;
		switch( t ) {
		case TInst(c, _): c.get(); // force build
		default:
		}
		return values.get(k);
	}

	public function all() : Array<{ type : haxe.macro.Type, value : MetaComponent }> {
		var keys = [for( k in values.keys() ) k];
		keys.sort(Reflect.compare);
		return [for( k in keys ) { type : haxe.macro.Context.getType(k), value : values.get(k) }];
	}
}
#end
#end
