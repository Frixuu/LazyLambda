// SPDX-License-Identifier: MIT
package lazylambda.ops;

final class Fold {

    /**
        Accumulates all of the source iterator's items into a single value, in order of iteration.
        @param src The source iterator.
        @param initial The initial accumulator value.
        @param operation The folding function.
        @return The final value.
    **/
    @:generic
    public static extern inline overload function fold<S: Iterator<T>, T, R>(
        src: S,
        initial: R,
        operation: (accumulator: R, item: T) -> R
    ): R {
        var accumulator: R = initial;
        for (item in src) {
            accumulator = operation(accumulator, item);
        }
        return accumulator;
    }
    
    /**
        Sums all of the integers from the source iterator.
        @param src The source iterator.
        @return The final sum.
    **/
    @:generic
    public static extern inline overload function sum<S: Iterator<Int>>(src: S): Int {
        var sum: Int = 0;
        for (item in src) {
            sum += item;
        }
        return sum;
    }
    
    /**
        Sums all of the floats from the source iterator.
        @param src The source iterator.
        @return The final sum.
    **/
    @:generic
    public static extern inline overload function sumFloat<S: Iterator<Float>>(src: S): Float {
        var sum: Float = 0.0;
        for (item in src) {
            sum += item;
        }
        return sum;
    }
}
