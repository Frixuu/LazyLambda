# Introduction

LazyLambda is a functional iterator library for Haxe 4.2.0 or later.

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
