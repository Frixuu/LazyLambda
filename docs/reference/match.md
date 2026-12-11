# Match

## anyMatch()

```haxe
inline function anyMatch<S: Iterator<T>, T>(
    src: S,
    predicate: (item: T) -> Bool
): Bool
```

## allMatch()

```haxe
inline function allMatch<S: Iterator<T>, T>(
    src: S,
    predicate: (item: T) -> Bool
): Bool
```

## noneMatch()

```haxe
inline function noneMatch<S: Iterator<T>, T>(
    src: S,
    predicate: (item: T) -> Bool
): Bool
```
