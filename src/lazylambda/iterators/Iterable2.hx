// SPDX-License-Identifier: MIT
package lazylambda.iterators;

typedef Iterable2<S: Iterator<T>, T> = {
    function iterator(): S;
}
