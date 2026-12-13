# libasio - Cross-platform C++ library for asynchronous network programming

This is a `build2` package for the standalone version of the
[`asio`](https://think-async.com/Asio/) C++ library. It provides a
cross-platform library for network and low-level I/O programming with a
consistent asynchronous model using a modern C++ approach.

Asio provides the basic building blocks for C++ networking, concurrency and
other kinds of I/O. Asio is used in all kinds of applications, from phone apps
to the world's fastest share markets.


## Usage

To start using `libasio` in your project, add the following `depends`
value to your `manifest`, adjusting the version constraint as appropriate:

```
depends: libasio ^1.38.2
```

Then import the library in your `buildfile`:

```
import libs = libasio%lib{asio}
```


## Importable targets

This package provides the following importable targets:

```
lib{asio}
```

Note that on some platforms (such as MinGW) it may be necessary for
applications to define `_WIN32_WINNT` to an appropriate value. If it's not
defined the library's `config.hpp` header will issue a warning and choose a
default (currently `0x0601`, meaning Windows 7 and later, which is also the
value that the library is built with).


## Configuration variables

This package provides the following configuration variables:

```
[bool] config.libasio.ssl ?= false
```

If true, enable SSL support (disabled by default). To enable it, add the
following to your `manifest`:

```
depends:
\
libasio ^1.38.2
{
  require
  {
    config.libasio.ssl = true
  }
}
\
```
