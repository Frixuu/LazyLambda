<!-- markdownlint-disable no-inline-html -->

<h1 align="center">
    <img width="90px" src="https://raw.githubusercontent.com/Frixuu/LazyLambda/trunk/media/logo.webp" alt="Logo">
    <br>
    <span>LazyLambda</span>
</h1>

<p align="center">Functional iterators library for Haxe 4.2 and later.</p>

<p align="center">
    <img src="https://img.shields.io/github/license/Frixuu/LazyLambda?color=blue" height="20" alt="License">
    <img src="https://img.shields.io/github/actions/workflow/status/Frixuu/LazyLambda/lint.yml?label=lint" height="20" alt="Lint status">
    <img src="https://img.shields.io/github/actions/workflow/status/Frixuu/LazyLambda/test.yml?label=build" height="20" alt="Build status">
    <a href="https://codecov.io/gh/Frixuu/LazyLambda">
        <img src="https://img.shields.io/codecov/c/github/Frixuu/LazyLambda?token=KnvBAvUChN" height="20" alt="Code coverage %">
    </a>
</p>

## How to use

```haxe
using lazylambda.Prelude;
```

```haxe
array.iterator()
    .take(10)
    .filter(i -> i < 100)
    .map(i -> Std.string(i + 1))
    .join(", ");
```

## Documentation

See the rendered documentation at <https://lambda.frixuu.fyi/>.
