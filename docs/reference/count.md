# Count

Functions in this module count the items.

## count()

```haxe
inline function count<S: Iterator<T>, T>(src: S): Int
```

Counts the total amount of items in the iterator, consuming all of them.

Example:

```haxe
final count = [0, 1, 2].iterator().count();
trace(count); // 3
```

---

```haxe
inline function count<S: Iterator<T>, T>(
    src: S,
    predicate: (item: T) -> Bool
): Int
```

Counts the amount of items matching the predicate, consuming all of the items in the iterator.

Example:

```haxe
final count = [0, 1, 2, 3, 4].iterator().count(i -> i > 2);
trace(count); // 2
```
