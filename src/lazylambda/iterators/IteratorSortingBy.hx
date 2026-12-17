// SPDX-License-Identifier: MIT
package lazylambda.iterators;

import haxe.ds.ArraySort;
import haxe.iterators.ArrayIterator;
import lazylambda.NoItemsException;
import lazylambda.ds.Pair;

using lazylambda.Prelude;

#if target.static @:generic #end
final class IteratorSortingBy<S: Iterator<T>, T, K> implements IIterator<T> {

    private final src: S;
    private final selector: (T) -> K;
    private final comparator: (K, K) -> Int;
    private var sortedIterator: Null<ArrayIterator<Pair<T, K>>>;
    
    public function new(src: S, selector: (T) -> K, comparator: (K, K) -> Int) {
        this.src = src;
        this.selector = selector;
        this.comparator = comparator;
        this.sortedIterator = null;
    }
    
    private function ensureNextItem(): Void {
        if (this.sortedIterator == null) {
            final array = this.src.map(item -> new Pair(item, this.selector(item))).toArray();
            ArraySort.sort(array, (a, b) -> this.comparator(a.right, b.right));
            this.sortedIterator = array.iterator();
        }
    }
    
    public inline function hasNext(): Bool {
        this.ensureNextItem();
        return @:nullSafety(Off) (this.sortedIterator: ArrayIterator<Pair<T, K>>).hasNext();
    }
    
    public inline function next(): T {
        this.ensureNextItem();
        final iter = @:nullSafety(Off) (this.sortedIterator: ArrayIterator<Pair<T, K>>);
        return if (iter.hasNext()) {
            iter.next().left;
        } else {
            throw new NoItemsException();
        };
    }
}
