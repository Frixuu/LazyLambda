# Map

## map()

```haxe
inline function map<S: Iterator<T>, T, R>(
    src: S,
    transform: (T) -> R
): IIterator<R>
```

## mapNonNull()

```haxe
inline function mapNonNull<S: Iterator<T>, T, R>(
    src: S,
    transform: (T) -> Null<R>
): IIterator<R>
```

## values()

```haxe
inline function values<S: KeyValueIterator<K, V>, K, V>(src: S): IIterator<V>
```
