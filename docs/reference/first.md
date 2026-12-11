# First

## first()

```haxe
inline function first<S: Iterator<T>, T>(src: S): Option<T>
```

```haxe
inline function first<S: Iterator<T>, T>(
    src: S,
    predicate: (item: T) -> Bool
): Option<T>
```

## firstOrNull()

```haxe
inline function firstOrNull<S: Iterator<T>, T>(src: S): Null<T>
```

```haxe
inline function firstOrNull<S: Iterator<T>, T>(
    src: S,
    predicate: (item: T) -> Bool
): Null<T>
```

## firstOrThrow()

```haxe
inline function firstOrThrow<S: Iterator<T>, T>(src: S): T
```

```haxe
inline function firstOrThrow<S: Iterator<T>, T>(
    src: S,
    predicate: (item: T) -> Bool
): T
```
