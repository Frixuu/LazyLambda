// SPDX-License-Identifier: MIT
package lazylambda.ops;

import haxe.ds.Option;
import lazylambda.NoItemsException;

final class Reduce {

    /**
        Accumulates all of the source iterator's items into a single value, in order of iteration.
        @param src The source iterator.
        @param operation The folding function.
        @return The final value or `None` if the source iterator is empty.
    **/
    @:generic
    public static extern inline overload function reduce<S: Iterator<T>, T>(
        src: S,
        operation: (accumulator: T, item: T) -> T
    ): Option<T> {
    
        return if (src.hasNext()) {
            var accumulator: T = src.next();
            while (src.hasNext()) {
                accumulator = operation(accumulator, src.next());
            }
            Some(accumulator);
        } else {
            None;
        };
    }
    
    /**
        Accumulates all of the source iterator's items into a single value, in order of iteration.
        @param src The source iterator.
        @param operation The folding function.
        @return The final value or `null` if the source iterator is empty.
    **/
    @:generic
    public static extern inline overload function reduceOrNull<S: Iterator<T>, T>(
        src: S,
        operation: (accumulator: T, item: T) -> T
    ): Null<T> {
    
        return if (src.hasNext()) {
            var accumulator: T = src.next();
            while (src.hasNext()) {
                accumulator = operation(accumulator, src.next());
            }
            accumulator;
        } else {
            null;
        };
    }
    
    /**
        Accumulates all of the source iterator's items into a single value, in order of iteration.
        @param src The source iterator.
        @param operation The folding function.
        @return The final value.
        @throws NoItemsException if the source iterator is empty.
    **/
    @:generic
    public static extern inline overload function reduceOrThrow<S: Iterator<T>, T>(
        src: S,
        operation: (accumulator: T, item: T) -> T
    ): T {
    
        return if (src.hasNext()) {
            var accumulator: T = src.next();
            while (src.hasNext()) {
                accumulator = operation(accumulator, src.next());
            }
            accumulator;
        } else {
            throw new NoItemsException();
        };
    }
    
    /**
        Returns the smallest element of the iterator, or null if the iterator was empty.
        @param src The source iterator.
        @return The smallest value.
    **/
    @:generic
    public static extern inline overload function minOrNull<S: Iterator<T>, T: Float>(
        src: S
    ): Null<T> {
    
        return if (src.hasNext()) {
            var min: T = src.next();
            while (src.hasNext()) {
                final next: T = src.next();
                if (min > next) {
                    min = next;
                }
            }
            min;
        } else {
            null;
        };
    }
}
