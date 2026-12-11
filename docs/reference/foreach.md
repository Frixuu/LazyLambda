# ForEach

## forEach()

```haxe
inline function forEach<S: Iterator<T>, T>(
    src: S,
    action: (item: T) -> Void
): Void
```

## forEachIndexed()

```haxe
inline function forEachIndexed<S: Iterator<T>, T>(
    src: S,
    action: (index: Int, item: T) -> Void
): Void 
```
