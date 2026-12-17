// SPDX-License-Identifier: MIT
package lazylambda.iterators;

import haxe.ds.ArraySort;
import haxe.iterators.ArrayIterator;
import lazylambda.NoItemsException;
import lazylambda.ops.Collect;

#if target.static @:generic #end
final class IteratorSorting<S: Iterator<T>, T> implements IIterator<T> {

    private final src: S;
    private final comparator: (T, T) -> Int;
    private var sortedIterator: Null<ArrayIterator<T>>;
    
    public inline function new(src: S, comparator: (T, T) -> Int) {
        this.src = src;
        this.comparator = comparator;
        this.sortedIterator = null;
    }
    
    private function ensureNextItem(): Void {
        if (this.sortedIterator == null) {
            final array = Collect.toArray(this.src);
            ArraySort.sort(array, this.comparator);
            this.sortedIterator = array.iterator();
        }
    }
    
    public inline function hasNext(): Bool {
        this.ensureNextItem();
        return @:nullSafety(Off) (this.sortedIterator: ArrayIterator<T>).hasNext();
    }
    
    public inline function next(): T {
        this.ensureNextItem();
        final iter = @:nullSafety(Off) (this.sortedIterator: ArrayIterator<T>);
        return if (iter.hasNext()) {
            iter.next();
        } else {
            throw new NoItemsException();
        };
    }
}
