# Collect

Functions in this module terminate iteration,
collecting their items into data structures.

## toArray()

```haxe
inline function toArray<S: Iterator<T>, T>(src: S): Array<T>
```

Collects all items into a [dynamic-size array](https://api.haxe.org/Array.html).

## toVector()

```haxe
inline function toVector<S: Iterator<T>, T>(src: S): Vector<T>
```

Collects all items into a [fixed-size vector](https://api.haxe.org/haxe/ds/Vector.html).

## toList()

```haxe
inline function toList<S: Iterator<T>, T>(src: S): List<T>
```

Collects all items into a [linked list](https://api.haxe.org/haxe/ds/List.html).

## toMap()

```haxe
inline function toMap<S: KeyValueIterator<K, V>, K, V>(src: S): Map<K, V> 
```

Collects all key-value pairs into a [map](https://api.haxe.org/haxe/ds/Map.html).

## toMapWith()

```haxe
inline function toMapWith<S: Iterator<T>, T, K, V>(
    src: S,
    keySelector: (T) -> K,
    valueSelector: (T) -> V
): Map<K, V>
```

Collects all items into a [map](https://api.haxe.org/haxe/ds/Map.html),
using custom selector functions.

Example:

```haxe
final map = [0, 1, 2]
    .iterator()
    .toMapWith(
        i -> Std.string(i),
        i -> i + 1
    );

trace(map); // ["0" => 1, "1" => 2, "2" => 3]
```
