# Reduce

Accumulates all of the items in the iterator in a one object.

Unlike [Fold](./fold.md), Reduce does not define the initial state,
meaning the operation can fail if the input iterator is empty.

## reduce()

```haxe
inline function reduce<S: Iterator<T>, T>(
    src: S,
    operation: (accumulator: T, item: T) -> T
): Option<T> 
```

## reduceOrNull()

```haxe
inline function reduceOrNull<S: Iterator<T>, T>(
    src: S,
    operation: (accumulator: T, item: T) -> T
): Null<T>
```

## reduceOrThrow()

```haxe
inline function reduceOrThrow<S: Iterator<T>, T>(
    src: S,
    operation: (accumulator: T, item: T) -> T
): T 
```
