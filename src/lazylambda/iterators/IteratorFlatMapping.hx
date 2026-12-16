// SPDX-License-Identifier: MIT
package lazylambda.iterators;

#if target.static @:generic #end
final class IteratorFlatMapping<
        S: Iterator<T>, T, U: Iterable2<V, R>, V: Iterator<R>, R> implements IIterator<R> {
        
    private final src: S;
    private final transform: (T) -> U;
    private var current: Null<V>;
    
    public inline function new(src: S, transform: (T) -> U) {
        this.src = src;
        this.transform = transform;
        this.current = null;
    }
    
    private function ensureNextItem(): Void {
        final src = this.src;
        while (this.current == null && src.hasNext()) {
            final candidate = this.transform(src.next()).iterator();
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
