# Zip

Functions in this module combine multiple iterators.

## zip()

```haxe
inline function zip<ST: Iterator<T>, T, SU: Iterator<U>, U>(
    left: ST,
    right: SU
): IIterator<Pair<T, U>>
```

Returns a new iterator, returning pairs of items from both input iterators.
It has the length of the shortest one.

Example:

```haxe
final left = [0, 1];
final right = ["foo", "bar", "baz"];
        
final zipped = left.iterator().zip(right.iterator());
Assert.isTrue(zipped.hasNext());
Assert.same(new Pair(0, "foo"), zipped.next());
Assert.same(new Pair(1, "bar"), zipped.next());
Assert.isFalse(zipped.hasNext());
```
