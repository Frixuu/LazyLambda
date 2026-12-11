// SPDX-License-Identifier: MIT
package lazylambda.iterators;

import lazylambda.NoItemsException;

#if target.static @:generic #end
final class IteratorZipping<ST: Iterator<T>, T, SU: Iterator<U>, U, R> implements IIterator<R> {

    private final left: ST;
    private final right: SU;
    private final transform: (T, U) -> R;
    
    public inline function new(left: ST, right: SU, transform: (T, U) -> R) {
        this.left = left;
        this.right = right;
        this.transform = transform;
    }
    
    public inline function hasNext(): Bool {
        return this.left.hasNext() && this.right.hasNext();
    }
    
    public inline function next(): R {
    
        if (!this.hasNext()) {
            throw new NoItemsException();
        }
        
        return transform(this.left.next(), this.right.next());
    }
}
