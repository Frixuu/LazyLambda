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
        
final array = left
    .iterator()
    .zip(right.iterator())
    .toArray();

trace(array); // [new Pair(0, "foo"), new Pair(1, "bar")]
```
