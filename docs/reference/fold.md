# Fold

Folding turns all of the items in the iterator into one object.

Unlike [Reduce](./reduce.md), it uses an explicit initial state:
the operation does not fail when the input iterator is empty.

## fold()

```haxe
inline function fold<S: Iterator<T>, T, R>(
    src: S,
    initial: R,
    operation: (accumulator: R, item: T) -> R
): R
```

Accumulates all of the items into a single value, in order of iteration.

Example:

```haxe
final array = ["he", "ll", "o ", "wor", "ld!"];
final str = array
    .iterator()
    .fold(
        new StringBuf(),
        (b, s) -> {
            b.add(s);
            b;
        }
    )
    .toString();
        
trace(str); // "hello world!"
```

## sum()

```haxe
inline function sum<S: Iterator<Int>>(src: S): Int
```

## sumFloat()

```haxe
inline function sumFloat<S: Iterator<Float>>(src: S): Float
```
