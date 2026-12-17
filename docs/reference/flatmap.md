# FlatMap

## flatMap()

```haxe
inline function flatMap<S: Iterator<T>, T, U: Iterable2<V, R>, V: Iterator<R>, R>(
    src: S,
    transform: (T) -> U
): IIterator<R>
```

Examples:

```haxe
final src = [1, 2, 3];
final array = src
    .iterator()
    .flatMap(i -> [i * 3, i * 3 + 1])
    .toArray();

trace(array); // [3, 4, 6, 7, 9, 10]
```

```haxe
final src = [{tags: ["foo", "bar"]}, {tags: ["bar", "baz"]}];
final array = src
    .iterator()
    .flatMap(o -> o.tags)
    .distinct()
    .toArray();

trace(array); // ["foo", "bar", "baz"]
```

## flatten()

```haxe
inline function flatten<S: Iterator<T>, T: Iterable2<U, R>, U: Iterator<R>, R>(
    src: S
): IIterator<R>
```
