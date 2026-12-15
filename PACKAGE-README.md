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
default (currently `0x0601`, meaning Windows 7 and later). The library is
built with the value from `config.cc.poptions` or `config.cxx.poptions` if
the configuration defines it, and with the same default otherwise.


## Configuration variables

This package provides the following configuration variables:

```
[bool]   config.libasio.ssl                        ?= false

[bool]   config.libasio.disable_std_atomic_wait    ?= false
[bool]   config.libasio.disable_windows_srwlock    ?= false
[bool]   config.libasio.disable_iocp               ?= false
[bool]   config.libasio.disable_epoll              ?= false
[bool]   config.libasio.disable_eventfd            ?= false
[bool]   config.libasio.disable_timerfd            ?= false
[bool]   config.libasio.disable_futex              ?= false
[bool]   config.libasio.disable_kqueue             ?= false
[bool]   config.libasio.disable_dev_poll           ?= false
[bool]   config.libasio.disable_threads            ?= false
[bool]   config.libasio.disable_inline_variables   ?= false
[bool]   config.libasio.no_typeid                  ?= false
[bool]   config.libasio.no_deprecated              ?= false
[bool]   config.libasio.no_ts_executors            ?= false
[bool]   config.libasio.use_ts_executor_as_default ?= false
[bool]   config.libasio.enable_handler_tracking    ?= false
[bool]   config.libasio.enable_buffer_debugging    ?= false
[bool]   config.libasio.disable_buffer_debugging   ?= false
[bool]   config.libasio.enable_version_namespace   ?= false
[string] config.libasio.version_namespace          ?= [null]
```

If `config.libasio.ssl` is true, enable SSL support (disabled by default). To
enable it, add the following to your `manifest`:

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

The other variables map to the `ASIO_*` macros of the same name (for example,
`config.libasio.no_typeid` to `ASIO_NO_TYPEID`). They change the library's
ABI, so your code and the library must be built with the same values. If a
variable is set, the library is built with its macro and exports it. Each
variable is also exported as `libasio.*` target metadata (`version_namespace`
only if set). Defining one of these macros yourself (say, before including
`asio.hpp`) makes your code no longer match the built library, and it fails to link
or breaks at runtime. Set them in the configuration (or `require` them in your
`manifest`) instead. They default to upstream's behavior, which is to leave
the macro undefined.
