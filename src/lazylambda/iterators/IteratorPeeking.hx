// SPDX-License-Identifier: MIT
package lazylambda.iterators;

#if target.static @:generic #end
final class IteratorPeeking<S: Iterator<T>, T> implements IIterator<T> {

    private final src: S;
    private final action: (T) -> Void;
    
    public inline function new(src: S, action: (T) -> Void) {
        this.src = src;
        this.action = action;
    }
    
    public inline function hasNext(): Bool {
        return this.src.hasNext();
    }
    
    public inline function next(): T {
        final item: T = this.src.next();
        this.action(item);
        return item;
    }
}
