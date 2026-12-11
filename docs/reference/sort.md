# Sort

## sorted()

```haxe
inline function sorted<S: Iterator<Int>>(src: S): IIterator<Int>
```

```haxe
inline function sorted<S: Iterator<String>>(src: S): IIterator<String>
```

```haxe
inline function sorted<S: Iterator<T>, T: Comparable<T>>(src: S): IIterator<T>
```

## sortedWith()

```haxe
inline function sortedWith<S: Iterator<T>, T>(
    src: S,
    comparator: (lhs: T, rhs: T) -> Int
): IIterator<T>
```

## sortedBy()

```haxe
inline function sortedBy<S: Iterator<T>, T>(
    src: S,
    selector: (item: T) -> Int
): IIterator<T>
```
