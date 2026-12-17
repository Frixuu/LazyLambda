// SPDX-License-Identifier: MIT
package lazylambda.iterators;

#if target.static @:generic #end
final class IteratorFlattening<S: Iterator<T>, T: Iterable2<U, R>, U: Iterator<R>, R>
    implements IIterator<R> {
    
    private final src: S;
    private var current: Null<U>;
    
    public inline function new(src: S) {
        this.src = src;
        this.current = null;
    }
    
    private function ensureNextItem(): Void {
        final src = this.src;
        while (this.current == null && src.hasNext()) {
            final candidate = src.next().iterator();
            if (candidate.hasNext()) {
                this.current = candidate;
            }
        }
    }
    
    public inline function hasNext(): Bool {
        this.ensureNextItem();
        final iter = this.current;
        return iter != null && iter.hasNext();
    }
    
    public inline function next(): R {
    
        this.ensureNextItem();
        final iter = this.current;
        if (iter == null) {
            throw new NoItemsException();
        }
        
        final item = iter.next();
        if (!iter.hasNext()) {
            this.current = null;
        }
        
        return item;
    }
}
