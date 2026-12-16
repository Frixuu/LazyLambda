// SPDX-License-Identifier: MIT
package lazylambda.ops;

import lazylambda.iterators.IIterator;
import lazylambda.iterators.Iterable2;
import lazylambda.iterators.IteratorFlatMapping;

final class FlatMap {

    /**
        Yields all elements of the collections created from elements of the original iterator.
        @param src The source iterator.
        @param transform The function to apply.
        @return A new iterator.
    **/
    @:generic
    public static extern inline overload function flatMap<S: Iterator<T>, T, U: Iterable2<V, R>, V: Iterator<R>, R>(
        src: S,
        transform: (T) -> U
    ): IIterator<R> {
        return new IteratorFlatMapping(src, transform);
    }
}
