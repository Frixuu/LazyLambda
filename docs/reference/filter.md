# Filter

Functions in this module filter out certain elements.

## filter()

```haxe
inline function filter<S: Iterator<T>, T>(
    src: S,
    predicate: (item: T) -> Bool
): IIterator<T>
```

Returns a new iterator consisting of only the elements that match the predicate.

Example:

```haxe
final array = [1, 2, 3, 4, 5]
    .iterator()
    .filter(i -> i % 2 == 1)
    .toArray();

trace(array); // [1, 3, 5]
```

## filterIs()

```haxe
inline function filterIs<S: Iterator<T>, T, R>(
    src: S,
    matcher: EitherType<Enum<R>, EitherType<Class<R>, Any>>
): IIterator<R>
```

Returns a new iterator consisting of only the elements
that are of certain type.

This can be one of:

- a class or an interface (generics-erased),
- an enum (generics-erased),
- `Bool`.

> [!IMPORTANT]
> Previous version of this documentation claimed `matcher` can also be `Int` or `Float`.  
> The function will still accept them, but you may find that
> the Haxe runtime can sometimes convert floats to integers before boxing them.
>
> This happens even on static targets. This WILL break your assumptions. Beware.

Example:

```haxe
final source: Array<Any> = ["hello", 1, 2, false, "world", 5.6, {}, [7]];
final array = source
    .iterator()
    .filterIs(String)
    .toArray();

trace(array); // ["hello", "world"]
```

## filterNonNull()

```haxe
inline function filterNonNull<S: Iterator<Null<T>>, T>(src: S): IIterator<T>
```

Returns a new iterator that yields only the items that are not null.

Example:

```haxe
final array = ["hello", null, "world", null, null]
    .iterator()
    .filterNonNull()
    .toArray();

trace(array); // ["hello", "world"]
```

## filterSome()

```haxe
inline function filterSome<S: Iterator<Option<T>>, T>(src: S): IIterator<T>
```

Returns a new iterator that yields only the items that are not None.

Example:

```haxe
final array = [Some("hello"), None, Some("world"), None, None]
    .iterator()
    .filterSome()
    .toArray();

trace(array); // ["hello", "world"]
```
