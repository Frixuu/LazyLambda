<!-- markdownlint-disable no-inline-html -->
# Introduction

<img class="right" src="https://raw.githubusercontent.com/Frixuu/LazyLambda/trunk/media/logo.webp" alt="Logo" width="200" height="200" style="padding: 1.5em;">

LazyLambda is a functional iterator library for Haxe.

Inspired by Java's [Stream API](https://docs.oracle.com/en/java/javase/27/docs/api/java.base/java/util/stream/Stream.html)
and Rust's [Iterator trait](https://doc.rust-lang.org/std/iter/trait.Iterator.html),
LazyLambda lets you do traversal, filter, and projection operations on sequences of elements.

Requires Haxe version 4.2.0 or later.
Tested with versions from 4.2.0 to 4.3.7,
with best effort support for Haxe 5 nightlies.

Haxelib: <https://lib.haxe.org/p/lazylambda>  
GitHub: <https://github.com/Frixuu/LazyLambda>  
Tangled (mirror): <https://tangled.org/frixuu.fyi/lazy-lambda>

## Installing the library

LazyLambda is [available on Haxelib](https://lib.haxe.org/p/lazylambda/).
To install the newest stable version, run:

```bash
haxelib install lazylambda
```

To install a specific version, run:

```bash
haxelib install lazylambda 0.1.0
```

LazyLambda is also [hosted on GitHub](https://github.com/Frixuu/LazyLambda).
To install the nightly version, run:

```bash
haxelib git lazylambda https://github.com/Frixuu/LazyLambda
```

## Quick start

First, include the library in your project:

```hxml
--library lazylambda
```

Then, import its extension methods in your Haxe file.
Most of the time, you want to include:

```haxe
using lazylambda.Prelude;
```

You're all set! Try to use new methods on the [Iterator](https://api.haxe.org/Iterator.html) type:

```haxe
final array = [0, 1, 2];
array.iterator()
    .map(i -> Std.string(i + 1))
    .join(", ");
```

## License

The LazyLambda source is provided under the [MIT license](https://opensource.org/license/MIT).
